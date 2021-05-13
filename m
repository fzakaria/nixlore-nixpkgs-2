From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Prometheus 2.26.0 + exporter updates
Date: Thu, 13 May 2021 21:06:49 +0000
Message-ID: <122637.c840834731@nixpkgs.nixlore.dev>
In-Reply-To: <122637@nixpkgs.nixlore.dev>
References: <122637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122637#issuecomment-840834731
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WilliButz @globin @ajs124 (and whoever else cares about this subsystem): we still have the `prometheus-haproxy-exporter` packaged in here as it's well-supported by upstream (so it's fine). However since `haproxy` at v2 there's also a builtin prometheus exporter (that we build by default IIRC), so I'm wondering if we want to keep this exporter anyways.
