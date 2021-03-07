From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gtk program about dialog close button has no function
Date: Sun, 07 Mar 2021 01:52:41 +0000
Message-ID: <115111.c792156603@nixpkgs.nixlore.dev>
In-Reply-To: <115111@nixpkgs.nixlore.dev>
References: <115111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115111#issuecomment-792156603
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not see anything weird in the code:

https://github.com/ApostropheEditor/Apostrophe/blob/021c8bcfc22190665b42249b6772a4afbdaf6aed/data/ui/About.ui.in#L32-L48
https://github.com/ApostropheEditor/Apostrophe/blob/021c8bcfc22190665b42249b6772a4afbdaf6aed/apostrophe/application.py#L284-L291

The buttons are mentioned in [`GtkAboutDialog` docs](https://developer.gnome.org/gtk3/stable/GtkAboutDialog.html):

> It is also possible to show a GtkAboutDialog like any other GtkDialog, e.g. using gtk_dialog_run(). In this case, you might need to know that the “Close” button returns the GTK_RESPONSE_CANCEL response id.
