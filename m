From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gtk3: Use tracker3 for search
Date: Thu, 26 Nov 2020 21:47:59 +0000
Message-ID: <101537.c734488259@nixpkgs.nixlore.dev>
In-Reply-To: <101537@nixpkgs.nixlore.dev>
References: <101537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101537#issuecomment-734488259
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running gedit linked against this GTK on Ubuntu, the file chooser seems to work and even search does seem to show some recursive results. Though it does not seem to be complete and complains in the logs:

```
(gedit:82407): Tracker-CRITICAL **: 22:29:36.021: tracker_sparql_connection_close: assertion 'TRACKER_IS_SPARQL_CONNECTION (connection)' failed

(gedit:82407): Gtk-CRITICAL **: 22:29:36.021: Could not init tracker3 search engine: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.Tracker3.Miner.Files was not provided by any .service files
```
