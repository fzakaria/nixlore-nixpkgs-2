From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workbench: init at 43.3
Date: Tue, 18 Jun 2024 09:27:04 +0000
Message-ID: <208866.c2175634055@nixpkgs.nixlore.dev>
In-Reply-To: <208866@nixpkgs.nixlore.dev>
References: <208866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208866#issuecomment-2175634055
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
(.re.sonny.Workbench-wrapped:529736): .re.sonny.Workbench-wrapped-CRITICAL **: 17:19:43.028: Flatpak required
Workbench is only meant to be run sandboxed in a specific target environment.
Bypassing this will exposes users to arbitrary code execution and breakage.
```

https://github.com/workbenchdev/Workbench/blob/b16fc2ddecd7c4eab28312cddb7aea3fbf033fdf/src/bin.js#L21

Obviously the author doesn't want this program to run outside of flatpak (although the reason is far-fetched). We may not want to workaround this.
