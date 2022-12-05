From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix_workspace: support gstreamer 0.10
Date: Mon, 05 Dec 2022 10:16:48 +0000
Message-ID: <157528.c1337083685@nixpkgs.nixlore.dev>
In-Reply-To: <157528@nixpkgs.nixlore.dev>
References: <157528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157528#issuecomment-1337083685
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @michaeladler, so I found a [support post](https://support.citrix.com/article/CTX224988/gstreamer-1x-support-on-receiver-for-linux-rfl) which mentions that a newer version can be used, but I'm not sure that applies to the HDX Media Plugin. I can try to update it, but sadly I can't test it anymore.

---

**Edit** Looking at it a bit more, I don't think it's possible, it has to be gstreamer `0.10` https://github.com/NixOS/nixpkgs/pull/157528/files#diff-bd010f3c43ff2cbd6b30824e2bd77e21ce2f8d11768ef57a594574e8794bcdf2L182. I'm assuming this won't update for a long time, since this version is extremely old.
