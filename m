From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Sat, 26 Feb 2022 22:05:27 +0000
Message-ID: <161003.c1052686069@nixpkgs.nixlore.dev>
In-Reply-To: <161003@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#issuecomment-1052686069
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the code, but I got different output. I don’t think we’re going to be able to rely on the system to tell what UTIs correspond to a mime type because it would be system-specific and impure. 😕

```
$ ./MIMEtoUTI text/plain
public.plain-text
com.omnigroup.omnifocus2.export-filetype.plain-text
```
