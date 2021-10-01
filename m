From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [For Testing purposes only]
Date: Fri, 01 Oct 2021 12:41:25 +0000
Message-ID: <139514.c932192311@nixpkgs.nixlore.dev>
In-Reply-To: <139514@nixpkgs.nixlore.dev>
References: <139514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139514#issuecomment-932192311
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After giving some more thoughts, I've decided against including the `-n` change here. It should be part of a larger PR to enable `-u` inside stdenv and only add the `-n` where necessary.
I'm going to just change the style of the arithmetic suggested by andrew.
