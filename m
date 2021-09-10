From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yad: 9.0 -> 10.1
Date: Fri, 10 Sep 2021 07:17:36 +0000
Message-ID: <133911.r751113920@nixpkgs.nixlore.dev>
In-Reply-To: <133911@nixpkgs.nixlore.dev>
References: <133911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133911#pullrequestreview-751113920
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://github.com/v1cont/yad/blob/master/NEWS

> Version 10.1
> - don't make rows homogeneous when form has a text field
> 
> Version 10.0
> - many improvements in text-info dialog
> - uses monospace font by default
> - added search-bar instead of popup search field (can be disabled)
> - added more GtkSourceView capabilities (use --help-source to see full list of those options)
> - added in-place editing and file operations throug popup menu or keybindings
> - added search bar to html dialog (can be disabled)
> - added Ctrl+O and Ctrl+Q shortcuts to html dialog
> - added --f1-action which run command when F1 was pressed
> - added --changed-action to form dialog for control states of switcher fields like check or combo boxes
> - fixed build with musl
> - added yad-settings script. this is yad-based frontend for edit yad settings
> - force using small icons in list dialog if icon is not a real filename
> - fixed fitting image in picture dialog
> 
> Version 9.3
> - fix freezing main window on --row-action in list or `@cmd` in form dialogs
> 
> Version 9.2
> - some fixes of menu in editable lists
> - add two additional item to menu in editable lists - "move up" and "move down"
> - use double quotes for arguments in default interpreter command
> 
> Version 9.1
> - fix --version option

---

Builds, basic functionality works. Tested with the following command:

```
yad --width 300 --entry --title "Test yad upgrade" \
    --image=gnome-shutdown \
    --button="looks" --button="good" --button="to" --button="me" \
    --text "from 9.0 to 10.1" \
    --entry-text "apple" "boy" "cat" "dog"
```

The result looks good:

![屏幕截图 2021-09-10 15 15 49](https://user-images.githubusercontent.com/20080233/132815033-c116d0c5-e330-4f15-a8d4-b66e921e5e54.png)

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
