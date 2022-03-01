From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos-unstable_blocked_on_evaluation_error_=E2=80=9Cerror:_?= =?utf-8?q?unexpected_EOF_reading_a_line=E2=80=9D?=
Date: Tue, 01 Mar 2022 10:57:16 +0000
Message-ID: <162317.c1055301031@nixpkgs.nixlore.dev>
In-Reply-To: <162317@nixpkgs.nixlore.dev>
References: <162317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162317#issuecomment-1055301031
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that some success exceptions a week ago were thanks to lower RAM usage soon after evaluator restart.  No idea why it would happen, but that's what I thought after looking at the graphs of `ceres` https://monitoring.nixos.org/grafana/d/hkRCcV0mk/instance-metrics?orgId=1&from=1645236595934&to=1645487941388  with usage only very rarely getting low (<20%), like some kind of "memory leak".
