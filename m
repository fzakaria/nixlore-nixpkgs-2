From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromGit{Hub,Lab}: add meta.changelog
Date: Wed, 03 Nov 2021 14:22:01 +0000
Message-ID: <144141.c959223459@nixpkgs.nixlore.dev>
In-Reply-To: <144141@nixpkgs.nixlore.dev>
References: <144141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144141#issuecomment-959223459
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I usually rely on the plain URL being around in meta to quickly navigate to the project home or its changelog when editing or reviewing a package. While inheriting these values from the fetchers is a neat trick it does not improve the developer experience in my opinion.

I second this. I used to like the quick and convenience of `inherit (src) homepage;` as a package-er but as a reviewer it is very nice to just click (or whatever) the link rather than go to search.nixos.org find the package and click the homepage there, or type out the address by hand based on the `fetchFromGithub` values
