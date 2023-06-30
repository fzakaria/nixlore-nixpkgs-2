From: "yswtrue" <yswtrue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: genymotion failed to start
Date: Fri, 30 Jun 2023 07:03:54 +0000
Message-ID: <226867.c1614221807@nixpkgs.nixlore.dev>
In-Reply-To: <226867@nixpkgs.nixlore.dev>
References: <226867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226867#issuecomment-1614221807
X-GitHub-Login: yswtrue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know what causes this problem, because I have different qt version, so I have to add `        --unset "QT_PLUGIN_PATH" `  to `patchExecutable`, and it works for me, thanks for your patience and help
