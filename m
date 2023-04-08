From: "yashlala" <yashlala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium 111+ builds crashy under sway with output scale != 1
Date: Sat, 08 Apr 2023 19:31:49 +0000
Message-ID: <225277.c1500962037@nixpkgs.nixlore.dev>
In-Reply-To: <225277@nixpkgs.nixlore.dev>
References: <225277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225277#issuecomment-1500962037
X-GitHub-Login: yashlala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edrex It's similar.

Test command: `chromium --user-data-dir=$(mktemp -d)`

Output: 

```
[15233:15233:0408/122327.921960:ERROR:wayland_event_watcher.cc(38)] libwayland: xdg_wm_base@15: error 4: wrong configure serial: 13347

[0408/122327.930374:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[1]    15233 trace trap (core dumped)  chromium --user-data-dir=$(mktemp -d)
```

I've added package version numbers and log output to the Gist now.
