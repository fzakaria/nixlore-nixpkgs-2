From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-web: add wrapper
Date: Tue, 08 Nov 2022 21:14:50 +0000
Message-ID: <196885.c1307834210@nixpkgs.nixlore.dev>
In-Reply-To: <196885@nixpkgs.nixlore.dev>
References: <196885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196885#issuecomment-1307834210
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the ability to override basically anything in `element-web`, if a config is set. At least keep exposing the unwrapped attribute.
