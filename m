From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: screen unlocking broken by recent pam changes (in most lockers)
Date: Sun, 30 Jan 2022 08:59:03 +0000
Message-ID: <157112.c1025099308@nixpkgs.nixlore.dev>
In-Reply-To: <157112@nixpkgs.nixlore.dev>
References: <157112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157112#issuecomment-1025099308
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xsecurelock` on XMonad as well, I've got the following in my logs:

```
Jan 30 09:25:32 kktdr unix_chkpwd[1348786]: check pass; user unknown
Jan 30 09:25:35 kktdr unix_chkpwd[1348790]: check pass; user unknown
Jan 30 09:25:35 kktdr unix_chkpwd[1348790]: password check failed for user (eeva)
Jan 30 09:25:35 kktdr authproto_pam[1348785]: pam_unix(login:auth): authentication failure; logname= uid=1000 euid=1000 tty=:0 ruser=eeva rhost=localhost  user=eeva
Jan 30 09:25:37 kktdr unix_chkpwd[1348794]: check pass; user unknown
Jan 30 09:25:40 kktdr unix_chkpwd[1348798]: check pass; user unknown
Jan 30 09:25:40 kktdr unix_chkpwd[1348798]: password check failed for user (eeva)
Jan 30 09:25:42 kktdr unix_chkpwd[1348801]: check pass; user unknown
Jan 30 09:25:44 kktdr unix_chkpwd[1348810]: check pass; user unknown
Jan 30 09:25:44 kktdr unix_chkpwd[1348810]: password check failed for user (eeva)
Jan 30 09:25:46 kktdr xss-lock[1348785]: 2022-01-30T07:25:46Z 1348785 xsecurelock: pam_authenticate: Authentication failure.
```

seems pretty close

(and also, I saw this was patched already)
