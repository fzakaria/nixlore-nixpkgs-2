From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: smartctl_exporter ignores nvme devices by default
Date: Mon, 07 Apr 2025 09:59:18 +0000
Message-ID: <210041.c2782771832@nixpkgs.nixlore.dev>
In-Reply-To: <210041@nixpkgs.nixlore.dev>
References: <210041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210041#issuecomment-2782771832
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So there is a `smartctl-exporter` user/group mentioned in the systemd service definition:

The service uses DynamicUser=true, so there will not be a /etc/passwd entry for it.
