From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Sat, 28 Aug 2021 12:16:49 +0000
Message-ID: <130380.rc697862715@nixpkgs.nixlore.dev>
In-Reply-To: <130380.patch.0f4d3a87b46e@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev> <130380.patch.0f4d3a87b46e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#discussion_r697862715
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/about/fix-paths.patch b/pkgs/desktops/pantheon/apps/switchboard-plugs/about/fix-paths.patch
> @@ -1,26 +1,33 @@
> [...]
> +             update_button.clicked.connect (() => {
> +@@ -147,7 +147,7 @@ public class About.OperatingSystemView : Gtk.Grid {
> +         settings_restore_button.clicked.connect (settings_restore_clicked);
> 
> -         var bug_button = new Gtk.Button.with_label (_("Report a Problem"));
>           bug_button.clicked.connect (() => {
>  -            var appinfo = new GLib.DesktopAppInfo ("io.elementary.feedback.desktop");
>  +            var appinfo = new GLib.DesktopAppInfo ("@elementary_feedback@/bin/io.elementary.feedback.desktop");

I am not sure if this diff is good (as it has been here before this PR), I will look into this.
