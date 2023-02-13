From: "botovq" <botovq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blockers for dropping the unsupported LibreSSL 3.4
Date: Mon, 13 Feb 2023 23:07:27 +0000
Message-ID: <216207.c1428829672@nixpkgs.nixlore.dev>
In-Reply-To: <216207@nixpkgs.nixlore.dev>
References: <216207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216207#issuecomment-1428829672
X-GitHub-Login: botovq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The x400Address issue that was patched recently is present in LibreSSL 3.4. The fix is very small and applies to all older versions that have it, so it might be an option [patch it][1] while you sort out the other issues.

If you could share build logs for the foundationdb issues I can take a look if you want.

[1]: https://github.com/openbsd/src/commit/dbc8ff32ddf2c685f4e9a42b3f890b85c5992d68
