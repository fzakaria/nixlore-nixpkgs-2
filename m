From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] espanso: 0.7.3 -> 2.1.8
Date: Wed, 10 May 2023 13:46:30 +0000
Message-ID: <231062.c1542247325@nixpkgs.nixlore.dev>
In-Reply-To: <231062@nixpkgs.nixlore.dev>
References: <231062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231062#issuecomment-1542247325
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a version test to check whether the executable at least works.

To test its functionality I did the following:

```
$ cat ~/.config/espanso/default.yml
matches:
  - trigger: ":espanso"
    replace: "Hi there!"
$ espanso service start --unmanaged
$ espanso cmd search
# A search window shows up with `Hi there!`
# Hitting enter will type `Hi there!` in the active window.
```

After that typing `:espanso` in my browser will replace the text with `Hi there!`.
