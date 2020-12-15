From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] DocBook -> CommonMark
Date: Tue, 15 Dec 2020 20:06:21 +0000
Message-ID: <106845.rc543650832@nixpkgs.nixlore.dev>
In-Reply-To: <106845@nixpkgs.nixlore.dev>
References: <106845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106845#discussion_r543650832
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/trivial-builders.section.md b/doc/builders/trivial-builders.section.md
> @@ -0,0 +1,53 @@
> +# Trivial builders {#sec-trivial-builders}

It also looks like you changed the anchor name here. The anchor names do not affect whether a document is chapter or section so this change only serves to break links.
