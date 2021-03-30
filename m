From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Tue, 30 Mar 2021 07:45:25 +0000
Message-ID: <108063.c809995586@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#issuecomment-809995586
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This already looks very good!

>My main reason for working on it is I don't see other low-dependency/closure size alternatives, and it seems this is a requirement for using Markdown in the NixOS manual. I spent a few hours looking for one and didn't see anything.

Have you looked at general static-site-generators like Hugo? (Closure size ~90 MiB, https://hydra.nixos.org/build/140332734#tabs-details)

Have you thought about how the whole website could be built with this infrastructure? Would it make sense to have one build pipeline for the complete website including all manuals?

Do you have ideas for a design where the manuals are tightly integrated into the website, from an end-user perspective. The current website works well. To the user, it don't feels like a different site.
