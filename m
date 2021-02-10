From: "Rovanion" <Rovanion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus: Added package prometheus-slurm-exporter
Date: Wed, 10 Feb 2021 09:59:25 +0000
Message-ID: <112010.c776591775@nixpkgs.nixlore.dev>
In-Reply-To: <112010@nixpkgs.nixlore.dev>
References: <112010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112010#issuecomment-776591775
X-GitHub-Login: Rovanion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured out why the tests were failing. Turns out that they need a working Slurm controller configured to run. So I disabled the tests. Also removed the requested line and file about transitive dependencies.

If there is a way to make a service with a specific config available during the test phase I could try that.
