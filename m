From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpnc: don't produce non-free binaries by default
Date: Tue, 09 Nov 2021 22:34:24 +0000
Message-ID: <145072.c964607364@nixpkgs.nixlore.dev>
In-Reply-To: <145072@nixpkgs.nixlore.dev>
References: <145072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145072#issuecomment-964607364
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jerith666 I see from #144002 that you're actively using this package.  Could you test this and let us know if whatever functionality you need is still there with the non-OpenSSL gnutls version?  If not, we could try openssl 3 (which I'm more hesitant to do because it would be its first use in Nixpkgs).  But we need to do _something_ now that we know the version we're currently building on Hydra is non-redistributable.
