From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashlink: init at 1.12
Date: Sun, 26 Jun 2022 18:04:51 +0000
Message-ID: <179019.c1166603518@nixpkgs.nixlore.dev>
In-Reply-To: <179019@nixpkgs.nixlore.dev>
References: <179019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179019#issuecomment-1166603518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do I need to do something about that?

Yes. Either we fix it by removing the not supported flags or we mark it broken on that platform. Since upstream does not seem to have support for aarch64 I would suggest to mark it broken.
