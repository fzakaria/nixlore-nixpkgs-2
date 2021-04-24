From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 85: subversion-1.9.12: 3 advisories [6.5]
Date: Sat, 24 Apr 2021 10:47:11 +0000
Message-ID: <90993.c826073627@nixpkgs.nixlore.dev>
In-Reply-To: <90993@nixpkgs.nixlore.dev>
References: <90993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90993#issuecomment-826073627
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All three CVE's seem to address issues with the [jenkins plugin](https://plugins.jenkins.io/subversion/) and not subversion itself. Like https://github.com/NixOS/nixpkgs/issues/106244

@ckauhaus the NVD Configuration is `cpe:2.3:a:jenkins:subversion:*:*:*:*:*:jenkins:*:*` instead of e.g. `cpe:2.3:a:apache:subversion:*:*:*:*:*:*:*:*`. Do you think there is a way to make this distuingishable in either the subversion package or in vulnix?

Also relevant for https://github.com/NixOS/nixpkgs/issues/91001
