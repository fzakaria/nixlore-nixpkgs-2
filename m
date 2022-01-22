From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: fix aarch64 build
Date: Sat, 22 Jan 2022 14:29:09 +0000
Message-ID: <156167.c1019281195@nixpkgs.nixlore.dev>
In-Reply-To: <156167@nixpkgs.nixlore.dev>
References: <156167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156167#issuecomment-1019281195
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that we don't need to disable plugin_synaptics_rmi, just checked https://src.fedoraproject.org/rpms/fwupd/blob/rawhide/f/fwupd.spec#_233
