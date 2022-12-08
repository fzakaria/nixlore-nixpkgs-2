From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] prometheus-smartctl-exporter: unstable-2020-11-14 -> 0.9.1
Date: Thu, 08 Dec 2022 21:27:25 +0000
Message-ID: <205123.c1343383528@nixpkgs.nixlore.dev>
In-Reply-To: <205123@nixpkgs.nixlore.dev>
References: <205123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205123#issuecomment-1343383528
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is somehow getting stuck in the explicit `DeviceAllow` list for me. I configure `/dev/nvme0n1` but smartctl wants to access `/dev/nvme0`. Loosening the restriction a bit makes it work.
