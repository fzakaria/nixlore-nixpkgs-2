From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] submitting-changes.chapter.md: explain *why* we have three branches
Date: Tue, 18 Jul 2023 12:32:40 +0000
Message-ID: <225920.c1640127163@nixpkgs.nixlore.dev>
In-Reply-To: <225920@nixpkgs.nixlore.dev>
References: <225920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225920#issuecomment-1640127163
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is inline graphviz not rendered anymore?

it was the only inline graphviz figure in the entire manual, adding support for that to nixos-render-docs would've been so much more effort than it's worth. if a bunch of new users appear we may reevaluate that decision, but for now all graphviz must be rendered and referenced as svg (or any other graphviz output format, really, but preferrably svg).
