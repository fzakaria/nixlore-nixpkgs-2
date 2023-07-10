From: "Panadestein" <Panadestein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux 6.4 memory corruption
Date: Mon, 10 Jul 2023 09:20:49 +0000
Message-ID: <242185.c1628569892@nixpkgs.nixlore.dev>
In-Reply-To: <242185@nixpkgs.nixlore.dev>
References: <242185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242185#issuecomment-1628569892
X-GitHub-Login: Panadestein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting this. I can also confirm this crashes, that look very random to me. I suspected that it was something memory related, because when the crash happens my system feels very sluggish, and sometimes I have to reboot. Furthermore, I tried using the beta Firefox, but it also happened there. From the `about:crashes` I could not find any hint on the cause of the problem. In the linked Bugzilla thread there is a [workaround](https://lore.kernel.org/all/20230703182150.2193578-1-surenb%40google.com/), hopefully it will be implemented soon.
