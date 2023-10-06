From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2023-5217 (libvpx heap buffer overflow) tracking
Date: Fri, 06 Oct 2023 16:59:49 +0000
Message-ID: <258048.c1751112672@nixpkgs.nixlore.dev>
In-Reply-To: <258048@nixpkgs.nixlore.dev>
References: <258048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258048#issuecomment-1751112672
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is based on XUL, but I think the version of Firefox that comes from is very old. In the JS console in version 6.0.26, `Services.appinfo.platformVersion` evaluates to `"60.9.0"`, but running the same in the browser console of the most recent release of Firefox evaluates to `"118.0.1"`. Firefox 60.9.0 was [released](https://www.mozilla.org/en-US/firefox/60.9.0/releasenotes/) in September 2019. I don't know exactly how the scan was done, as the link to the scan results in the OP is broken.

I can contact their security email or post in the forums about this, but I'm not really sure what the best course of action here is in the meantime. There is Zotero 7 in beta, which patched this vulnerability in a recent build.
