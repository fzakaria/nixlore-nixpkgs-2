From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teamviewer never connects to its servers
Date: Mon, 15 Mar 2021 20:25:04 +0000
Message-ID: <96633.c799727091@nixpkgs.nixlore.dev>
In-Reply-To: <96633@nixpkgs.nixlore.dev>
References: <96633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96633#issuecomment-799727091
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue seems to have returned in version `15.15.5`. The difference is that TeamViewer can connect to its own servers but it's not possible to connect to another device or get an id or password. Overlay to version `15.8.3` fixes the issue.

PR that breaks it https://github.com/NixOS/nixpkgs/pull/115642
cc @jagajaga @dasuxullebt

---

Update: Version `15.9.5` works as well. Seems to be related to issues other users are facing: <https://community.teamviewer.com/English/discussion/102893/linux-v15-10-5-full-change-log>

---

Update: Version `15.16.8` is still broken.

---

Update: Version `15.17.6` is still broken.

---

Update: Version `15.18.5` is still broken.
