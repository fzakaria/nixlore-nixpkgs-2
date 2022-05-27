From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] environment: add qt6 plugin prefix to profileRelativeSessionVariables
Date: Fri, 27 May 2022 10:55:50 +0000
Message-ID: <174904.c1139509717@nixpkgs.nixlore.dev>
In-Reply-To: <174904@nixpkgs.nixlore.dev>
References: <174904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174904#issuecomment-1139509717
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A better approach might be adding this to the qt app wrapper, together with the removal of qt 4, would eliminate QT_PLUGIN_PATH from the global variables.
