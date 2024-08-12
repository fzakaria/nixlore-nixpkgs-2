From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: add basic provisioning
Date: Mon, 12 Aug 2024 14:22:17 +0000
Message-ID: <251598.c2284123793@nixpkgs.nixlore.dev>
In-Reply-To: <251598@nixpkgs.nixlore.dev>
References: <251598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251598#issuecomment-2284123793
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for the slow response. Maybe the provisioning can be tested in a separate nixos test (-file)?
> 
> From a quick glance, it seems to be mostly separate and not much shared between the provisioning and the other tests. When they are different tests, the non-patched kanidm test could still succeed when the provisioning patches don’t apply anymore.

That's a good suggestion. I think the most important thing is that regular kanidm maintenance is not blocked by provisioning. Assuming I move the provisioning tests to another file, do you know a good way to expose them on the package? I'm not sure how to run them if I guard them behind the `enableProvisioning` flag without adding a package alias.
