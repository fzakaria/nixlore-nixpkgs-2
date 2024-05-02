From: "mikunimaru" <mikunimaru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mozc: init at unstable-2024-02-09, fcitx5-mozc: 2.26.4220.102 -> unstable-2024-02-09
Date: Thu, 02 May 2024 10:53:51 +0000
Message-ID: <251706.c2090195680@nixpkgs.nixlore.dev>
In-Reply-To: <251706@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706#issuecomment-2090195680
X-GitHub-Login: mikunimaru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my personal opinion, IME bugs have serious impacts, so I don't think that improving redundancy should be a high priority. If the code is integrated carelessly, strict testing of operation with fcitx5-mozc will be required every time ibus-mozc is updated. Also, a problem occurring in one will delay updates to the other, which is unrelated.
