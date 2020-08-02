From: "Church-" <Church-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Teleport SSH/PKI Cluster Module: Init
Date: Sun, 02 Aug 2020 03:23:07 +0000
Message-ID: <93836.c667620099@nixpkgs.nixlore.dev>
In-Reply-To: <93836@nixpkgs.nixlore.dev>
References: <93836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93836#issuecomment-667620099
X-GitHub-Login: Church-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking over some more I do admit I do like the idea of having a user just set the attr set by them selves completely.

The only upper hand that my version has is:
* self-documenting via examples/description for each option
* has easy defaults baked in so someone could just deploy with just a 
```
teleport = {
  enable = true;
  nodename = "foo";
  ... and so on ...
};
```
And have the ssh service already enabled by default.
