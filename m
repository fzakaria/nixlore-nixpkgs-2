From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 100: glib-2.66.4: 2 advisories [7.5]
Date: Tue, 20 Apr 2021 06:27:02 +0000
Message-ID: <116873.c823009094@nixpkgs.nixlore.dev>
In-Reply-To: <116873@nixpkgs.nixlore.dev>
References: <116873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116873#issuecomment-823009094
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both CVE's have been fixed for `nixos-unstable` by upgrades (latest version in unstable: 2.66.8, fixed versions: CVE-2021-27218: 2.66.6,  CVE-2021-27219: 2.66.7).

Question is what to do for `20.09` (and `20.03`), would it be helpful to (try to) create a patch or at least mark it as "needs: port to stable"? And in what case does it make sense to add a block like the following?:

```
    extraMeta.knownVulnerabilities = [
      "CVE-2021-27218"
    ];
```
