From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/systemd-credentials-tpm2: Add tests for systemd credentials
Date: Mon, 20 Feb 2023 12:24:42 +0000
Message-ID: <217254.c1436923369@nixpkgs.nixlore.dev>
In-Reply-To: <217254@nixpkgs.nixlore.dev>
References: <217254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217254#issuecomment-1436923369
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Should be good to go now. I've cleaned the commit up and also added an additional check whether the software TPM process started up correctly, making the test more robust.
