From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Various Python package fixes after the migration to unittestCheckHook
Date: Sun, 21 Aug 2022 23:16:08 +0000
Message-ID: <187778.c1221640549@nixpkgs.nixlore.dev>
In-Reply-To: <187778@nixpkgs.nixlore.dev>
References: <187778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187778#issuecomment-1221640549
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried bumping to the latest version, to no avail.

Looks like these were probably broken the entire time, it's just that they were never ran until this hook was added ([Hydra build](https://hydra.nixos.org/build/187460082), it ran 0 tests).

No clue what's going on here, considering it passes in upstream CI, and we run [the same command](https://github.com/explosion/cymem/blob/1ec862e8f8369b17e114fb1cb026b087f8cf7f93/azure-pipelines.yml#L92).
