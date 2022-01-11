From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nscd service: fix ordering and start automatically
Date: Tue, 11 Jan 2022 17:33:40 +0000
Message-ID: <154320.c1010198762@nixpkgs.nixlore.dev>
In-Reply-To: <154320@nixpkgs.nixlore.dev>
References: <154320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154320#issuecomment-1010198762
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand this correctly, the idea is instead to make services which depend on name resolution run after NSS lookup targets are reached, so `multi-user.target` here should be fine.
