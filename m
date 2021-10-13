From: "phirsch" <phirsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: 1.2.5042 -> 1.4.1717
Date: Wed, 13 Oct 2021 12:06:33 +0000
Message-ID: <139887.c942233589@nixpkgs.nixlore.dev>
In-Reply-To: <139887@nixpkgs.nixlore.dev>
References: <139887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139887#issuecomment-942233589
X-GitHub-Login: phirsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2021-10-12T20:24:11.343878Z [rdesktop] ERROR system error 2 (No such file or directory) [path: /nix/store/nyv8aap6qwbbjyszxbly5mlvzyqlvyik-RStudio-2021.09.0+351/lib/rstudio/bin/resources/html/loading.html]; OCCURRED AT rstudio::core::Error rstudio::core::FilePath::openForRead(std::shared_ptr<std::basic_istream<char> >&) const src/cpp/shared_core/FilePath.cpp:1453; LOGGED FROM: void rstudio::desktop::MainWindow::onLoadFinished(bool) src/cpp/desktop/DesktopMainWindow.cpp:714

FWIW: There is a `resources/html/loading.html` file under `/lib/rstudio` (i.e. one level up from `/lib/rstudio/bin`).
