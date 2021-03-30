From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Tue, 30 Mar 2021 15:38:33 +0000
Message-ID: <108063.c810365169@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#issuecomment-810365169
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it normal that the syntax highlighting is so.. ehm... _minimal_?

I should choose a different color scheme for highlight.js. I'm currently using the one used by the existing manual, but it only uses shades of blue which seems bad for contrast.

> Have you looked at general static-site-generators like Hugo?

Not really, no. I'm also not actually sure what is an acceptable closure size cutoff to be used for the NixOS manual.

> Have you thought about how the whole website could be built with this infrastructure?

No, but I expect mmdoc will be needlessly constraining to use for a general purpose website. I am working on using it for my personal website though. 

> Would it make sense to have one build pipeline for the complete website including all manuals?

I don't know how the website is built currently, but I don't think anything here limits it from being built alongside the rest of the website.

> Do you have ideas for a design where the manuals are tightly integrated into the website, from an end-user perspective.

Not yet. I'll probably need to add a bit of templating so some HTML and styling can be injected to style it seamlessly.
