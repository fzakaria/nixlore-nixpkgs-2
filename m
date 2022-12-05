From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGo{module,package}: do not build with verbose flags
Date: Mon, 05 Dec 2022 10:24:32 +0000
Message-ID: <204497.c1337094934@nixpkgs.nixlore.dev>
In-Reply-To: <204497@nixpkgs.nixlore.dev>
References: <204497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204497#issuecomment-1337094934
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was thinking that it might be useful for test output as the flags are reused during `checkPhase` but we can add it if we find that we do actually need it.
