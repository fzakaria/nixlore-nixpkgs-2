From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib3mf: 2.0.0 -> 2.1.1
Date: Sat, 20 Mar 2021 02:12:33 +0000
Message-ID: <116952.c803227221@nixpkgs.nixlore.dev>
In-Reply-To: <116952@nixpkgs.nixlore.dev>
References: <116952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116952#issuecomment-803227221
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I noticed while building that we should split out include into a dev output

---

```
lib3mf: Ask if output path include (4.0M) could be split with outputs = [ ... "dev" ];
```
