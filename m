From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/doc: convert Chapter 7, 9, 10, 11, 12, 14, 15, 48 to CommonMark
Date: Tue, 07 Sep 2021 07:53:28 +0000
Message-ID: <129121.c914076480@nixpkgs.nixlore.dev>
In-Reply-To: <129121@nixpkgs.nixlore.dev>
References: <129121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129121#issuecomment-914076480
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I think we can:

- On `master` branch, do this: https://github.com/NixOS/nixpkgs/commit/90354922c244e17dd35b110fa9d5d1083fd18819 (probably needs someone other than me to check building the NixOS manual on both `master` and `staging-next` after doing this to check if there are any differents on the rendered content)
- Attempt to merge `master` into `staging-next`
- Delete `nixos/doc/manual/configuration/linux-kernel.xml`

---

- Update: I opened a PR for this: https://github.com/NixOS/nixpkgs/pull/136970
