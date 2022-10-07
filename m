From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_thunderbird=E2=80=99s_desktop_file_only_supports_web_browse?= =?utf-8?q?r_MIME_types?=
Date: Fri, 07 Oct 2022 02:36:17 +0000
Message-ID: <194851.c1271035086@nixpkgs.nixlore.dev>
In-Reply-To: <194851@nixpkgs.nixlore.dev>
References: <194851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194851#issuecomment-1271035086
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More specifically, the issue is that the desktop file lacks `x-scheme-handler/mailto` and `text/calendar` in the `MimeType` key.
