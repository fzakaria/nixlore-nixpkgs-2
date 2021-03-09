From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnd: 0.12.0 -> 0.12.1
Date: Tue, 09 Mar 2021 20:52:56 +0000
Message-ID: <115610.c794439516@nixpkgs.nixlore.dev>
In-Reply-To: <115610@nixpkgs.nixlore.dev>
References: <115610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115610#issuecomment-794439516
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did not edit the sha256 values in this expression. This is my first time contributing to nixpkgs and I was hoping for some guidance on what I would need to do to edit those values.

Set hashes to:

```
sha256 = "0000000000000000000000000000000000000000000000000000";

vendorSha256 = "0000000000000000000000000000000000000000000000000000";
```

Then run build and it fails, but it will print the correct values in the process. So just re-edit them and run the build again.
