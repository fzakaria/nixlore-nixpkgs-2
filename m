From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zettlr: 1.7.5 -> 1.8.7
Date: Tue, 16 Feb 2021 12:10:20 +0000
Message-ID: <106074.c779796713@nixpkgs.nixlore.dev>
In-Reply-To: <106074@nixpkgs.nixlore.dev>
References: <106074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106074#issuecomment-779796713
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally had some motivation to look at this again. I've updated to 1.8.7 which has come out in the meantime and investigated the fonts issue again. Seems like this was possibly a Zettlr bug since `buildFHSUserEnvBubbleWrap` does bind `/etc/fonts` in the output image, so globally installed fonts should work as expected.

Anyways, with 1.8.7 PDF export works again without adding a list of fonts to the image!
