From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worker: 4.9.0 -> 4.10.0
Date: Thu, 16 Dec 2021 13:00:25 +0000
Message-ID: <150401.c995793838@nixpkgs.nixlore.dev>
In-Reply-To: <150401@nixpkgs.nixlore.dev>
References: <150401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150401#issuecomment-995793838
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![](https://user-images.githubusercontent.com/20080233/146376434-2e6447c3-e7ce-4f9d-b846-88635febf168.png)

Basic funality works, ~~asks lots of questions on first run~~

http://www.boomerangsworld.de/cms/worker/changes.html#org4aac3fa

```
new features:

    the path jump dialog can now hide non-existing entries immediately without having to check all entries first. The hide button has been changed to a toggle button and it is also bound to Ctrl+e. There is no longer a dialog to ask for removal of non-existing entries from database. Use the regular cleanup button to remove those entries.
    add a log of executed commands which work on files. The log shows the last 1000 commands and can be accessed via the main window menu or the new "view command log" command (bound to C-x l in default config).

improvements:

    when filtering the file list and the filter string starts with a dot, hidden files are automatically shown. When the directory is changed, the previous state for showing/hiding hidden files is restored.
    many dialog and configuration windows can be closed by pressing Escape.
    the path jump dialog allows to move old, non-existing entries into an archive which is not shown by default and can be cleaned up separately. This makes using the path jump dialog faster for large databases.

fixes:

    improve performance when reading large directories when converting file times to local time.

other changes:

    updated Czech translation (Thanks to Petr Korviny)
```
