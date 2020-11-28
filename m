From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highlight: 3.57 -> 3.58
Date: Sat, 28 Nov 2020 05:23:18 +0000
Message-ID: <101342.c735041958@nixpkgs.nixlore.dev>
In-Reply-To: <101342@nixpkgs.nixlore.dev>
References: <101342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101342#issuecomment-735041958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 101342` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- almanah
- asciidoc-full-with-plugins
- btrbk
- udiskie

  1 package failed to build:

- public-inbox

  8 packages built:

- asciidoc-full
- ccache
- ccacheStdenv
- highlight
- knightos-kimg
- knightos-mktiupgrade
- ranger
- rep

public-inbox: tests fail on mac. Perl seems to be not setup properly.
```
t/nntpd-validate.t ......... skipped: GIANT_INBOX_DIR not defined for t/nntpd-validate.t                                                                                                    t/nntpd.t .................. 1/? blib/script/public-inbox-init: line 6: use: command not found                                                                                              blib/script/public-inbox-init: line 7: use: command not found                                                                                                                               blib/script/public-inbox-init: line 8: my: command not found                                                                                                                                blib/script/public-inbox-init: line 9: use: command not found                                                                                                                               blib/script/public-inbox-init: line 10: use: command not found                                                                                                                              blib/script/public-inbox-init: line 11: syntax error near unexpected token `'-base''                                                                                                        blib/script/public-inbox-init: line 11: `PublicInbox::Admin::require_or_die('-base');'
```
