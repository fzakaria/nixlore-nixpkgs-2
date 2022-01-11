From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixops: fix
Date: Tue, 11 Jan 2022 23:44:13 +0000
Message-ID: <154653.c1010470435@nixpkgs.nixlore.dev>
In-Reply-To: <154653@nixpkgs.nixlore.dev>
References: <154653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154653#issuecomment-1010470435
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess a downside to not vendoring them is that the following packages are re-enabled by this PR:
> 24 packages added:
> bitbucket-cli (init at 0.5.1) buttersink (init at 0.6.9) collectd (init at 5.12.0) collectd-data (init at 5.12.0) dir2opus (init at 0.12.2) fmbt (init at 0.42) libvmi (init at 0.12.0) mongodb (init at 3.4.24) mongodb-3_4 (init at 3.4.24) mongodb-3_6 (init at 3.6.23) mongodb-4_0 (init at 4.0.27) nixops (init at 1.7) opae (init at 1.0.0) pyditz (init at 0.11) qemu_xen_4_10 (init at 6.1.0) qemu_xen_4_10-light (init at 6.1.0) qemu_xen-light (init at 6.1.0) qemu_xen (init at 6.1.0) qubes-core-vchan-xen (init at 4.1.4) split2flac (init at 122) workrave (init at 1.10.31) xen-slim (init at 4.10.4) xen-light (init at 4.10.4) xen (init at 4.10.4)
