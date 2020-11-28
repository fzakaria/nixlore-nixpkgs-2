From: "StefanSchroeder" <StefanSchroeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add new meta-attributes to stdenv to permit URLs for screenshots
Date: Sat, 28 Nov 2020 20:17:23 +0000
Message-ID: <101417.c735285570@nixpkgs.nixlore.dev>
In-Reply-To: <101417@nixpkgs.nixlore.dev>
References: <101417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101417#issuecomment-735285570
X-GitHub-Login: StefanSchroeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't take it from here. The other (#15932) issue is quite complex, involves many aspects. I cannot even identify all the different parts that are involved.
Only one thing is for sure: information in the stdenv and the associated appstream data (if available) must be synchronized. 
Ideally, one should "rule" over the other to have one authoritative source of truth.
