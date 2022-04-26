From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpcap: move dev things to extra output
Date: Tue, 26 Apr 2022 14:50:58 +0000
Message-ID: <170415.c1109895061@nixpkgs.nixlore.dev>
In-Reply-To: <170415@nixpkgs.nixlore.dev>
References: <170415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170415#issuecomment-1109895061
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pcap-config` is a config tool script (basically a self-contained pkg-config predecessor) so it definitely belongs to `dev` output. Just make sure it still contains the right paths after the move.
