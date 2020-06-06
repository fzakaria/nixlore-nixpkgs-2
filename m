From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/security/acme: Issuing multiple certificates fails due to wrong file permissions
Date: Sat, 06 Jun 2020 18:41:20 +0000
Message-ID: <89502.c640101763@nixpkgs.nixlore.dev>
In-Reply-To: <89502@nixpkgs.nixlore.dev>
References: <89502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89502#issuecomment-640101763
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1cr0man just as a thought, but instead of adding random users to the `acme` group, could we just use xattrs to grant read permissions on the necessary key material?
