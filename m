From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: add basic provisioning
Date: Sun, 11 Aug 2024 09:45:30 +0000
Message-ID: <251598.c2282698755@nixpkgs.nixlore.dev>
In-Reply-To: <251598@nixpkgs.nixlore.dev>
References: <251598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251598#issuecomment-2282698755
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If a future update to kanidm comes along, the tests cannot succeed until the patches are updated. Does anyone have an idea on how we can decouple the tests into kanidm tests and "patched" kanidm tests that can run independently?
> 
> Any opinions on this?

Sorry for the slow response. Maybe the provisioning can be tested in a separate nixos test (-file)?

From a quick glance, it seems to be mostly separate and not much shared between the provisioning and the other tests.
When they are different tests, the non-patched kanidm test could still succeed when the provisioning patches don’t apply anymore.
