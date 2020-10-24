From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add firefox-policies w/ patch
Date: Sat, 24 Oct 2020 21:05:25 +0000
Message-ID: <94898.rc511514347@nixpkgs.nixlore.dev>
In-Reply-To: <94898.patch.55797064b20e@nixpkgs.nixlore.dev>
References: <94898@nixpkgs.nixlore.dev> <94898.patch.55797064b20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94898#discussion_r511514347
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/enterprise-policies.patch b/pkgs/applications/networking/browsers/firefox/enterprise-policies.patch
> @@ -0,0 +1,29 @@
> +diff --git a/toolkit/components/enterprisepolicies/EnterprisePolicies.js b/toolkit/components/enterprisepolicies/EnterprisePolicies.js

I'd love to see a bit more description as a comment before the actual diff. In a year from now it should still be crystal clear what this does. Reading in the diff is possible but probably harder than it should be.
