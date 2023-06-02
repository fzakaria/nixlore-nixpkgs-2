From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neomutt
Date: Fri, 02 Jun 2023 00:35:52 +0000
Message-ID: <232074.c1572961562@nixpkgs.nixlore.dev>
In-Reply-To: <232074@nixpkgs.nixlore.dev>
References: <232074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232074#issuecomment-1572961562
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[neomutt | MacPorts](https://ports.macports.org/port/neomutt/details/) seems to work — I can't tell whether they are running the tests, though, or not.

Here are the failing tests.

```console
Test test_editor_backspace...                   [ FAILED ]
  Case Common setup:
    editor_backspace.c:86: Check editor_buffer_get_lastchar(es) == 2... failed
    editor_backspace.c:87: Check editor_buffer_get_cursor(es) == 2... failed
Test test_editor_backward_char...               [ FAILED ]
  Case Common setup:
    editor_backward_char.c:87: Check editor_buffer_get_cursor(es) == 2... failed
Test test_editor_delete_char...                 [ FAILED ]
  Case Common setup:
    editor_delete_char.c:88: Check editor_buffer_get_lastchar(es) == 2... failed
Test test_editor_forward_char...                [ FAILED ]
  Case Common setup:
    editor_forward_char.c:88: Check editor_buffer_get_cursor(es) == 4... failed
Test test_editor_kill_eow...                    [ FAILED ]
  Case Common setup:
    editor_kill_eow.c:76: Check editor_buffer_get_lastchar(es) == 13... failed
Test test_editor_kill_word...                   [ FAILED ]
  Case Common setup:
    editor_kill_word.c:87: Check editor_buffer_get_lastchar(es) == 12... failed
    editor_kill_word.c:88: Check editor_buffer_get_cursor(es) == 6... failed
```
