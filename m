From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add a simple builder for merging self-contained NixOS modules
Date: Fri, 12 Nov 2021 20:06:06 +0000
Message-ID: <145507.c967453985@nixpkgs.nixlore.dev>
In-Reply-To: <145507@nixpkgs.nixlore.dev>
References: <145507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145507#issuecomment-967453985
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this more about *merging modules* or about *producing serialized output from NixOS module configs*?

(Hi, I'm bikeshedding!)

I think the name isn't good. It sounds too much like something the NixOS modules does already by itself, merging definitions.

What you have here is a function that takes multiple module system configurations as an input, and outputs a serialized version, right?

Do we already have a function that takes a single module system configuration as an input to serialize it as an output? I think we don't have one, an this is now it. There is no merging necessary for one configuration file, so the name doesn't really help.

Sadly, I don't really have a good suggestion for the name for such a helper.
