From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Polari does not work
Date: Fri, 02 Feb 2024 09:53:15 +0000
Message-ID: <149685.c1923454081@nixpkgs.nixlore.dev>
In-Reply-To: <149685@nixpkgs.nixlore.dev>
References: <149685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149685#issuecomment-1923454081
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
(polari:420976): Gjs-WARNING **: 17:51:52.883: Unhandled promise rejection. To suppress this warning, add an error handler to your promise chain with .catch() or a try-catch block around your await expression. Stack trace of the failed promise:
  _onRowActivated@resource:///org/gnome/Polari/js/connections.js:209:26
  activateSelected@resource:///org/gnome/Polari/js/connections.js:169:17
  InitialSetupWindow/<@resource:///org/gnome/Polari/js/initialSetup.js:49:39
  @resource:///org/gnome/Polari/js/main.js:42:13
```
Still exists on `24.05.20240115.c3e128f`.
