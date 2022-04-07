From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos-unstable_blocked_on_evaluation_error_=E2=80=9Cerror:_?= =?utf-8?q?unexpected_EOF_reading_a_line=E2=80=9D?=
Date: Thu, 07 Apr 2022 09:12:20 +0000
Message-ID: <162317.c1091393793@nixpkgs.nixlore.dev>
In-Reply-To: <162317@nixpkgs.nixlore.dev>
References: <162317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162317#issuecomment-1091393793
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to the foundation and Graham, the evaluator was migrated to a much more powerful machine.  So these RAM issues shouldn't happen anymore, and I lifted the temporary restriction of aarch64-linux from the primary jobset, since https://hydra.nixos.org/eval/1753830
