From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] pam: 1.3.1 -> 1.5.1
Date: Sun, 03 Jan 2021 14:24:32 +0000
Message-ID: <107185.c753625243@nixpkgs.nixlore.dev>
In-Reply-To: <107185@nixpkgs.nixlore.dev>
References: <107185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107185#issuecomment-753625243
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need to revert, changing `pam_tally` to `pam_faillock` also fixes the `su` issue.
