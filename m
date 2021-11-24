From: "byrongibson" <byrongibson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Request: Teapot, a compact, type-safe, 3D spreadsheet
Date: Wed, 24 Nov 2021 00:44:43 +0000
Message-ID: <147213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147213
X-GitHub-Login: byrongibson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Teapot is an interesting project that implements a compact spreadsheet in roughly 140k, with the following features:

- **UI:**  Ncurses terminal UI, FLTK windowed GUI, and a batch processing mode all available.
- **Cell Syntax:**  Cell locations represented as lists of coordinates.  Eg, instead of "B1" or "R1C2", cells are referenced as "@(1,2,0)".
- **Three Dimensions:**  This 3-coordinate style adds a third dimension to the spreadsheet, reducing the need for hiding columns or rows of intermediate results as is sometimes the case in traditional spreadsheets, among other things.
- **Relative References:**  This also enables both relative cell and relative formula references that make refactoring the spreadsheet easier.
- **Type-Safety:**  All values have a type, and all operations and formulas check types.  No more adding a float to a string and getting a (probably undesirable) result.
- **Iterative Expressions:**  Modeled on clocked expressions, these solve problems with circular dependencies in traditional spreadsheets and effectively make teapot Turing-complete.
- **Platform-Independent File format:**  Defined by XDR and portable across machines, especially floating point representation that may differ across platforms
- **Legacy File format support:**  Portable ASCII file format, standard CSV, SpreadsheetCalculator SC and Lotus 1-2-3 WK1 format.
- **Extensibility:**  Easily extended by new functions in C.
- **Internationalization:**  Can be internationalized and comes with English, Dutch, German and Polish message catalogs.
- **Interoperability:**  Interfaces to troff/tbl, LATEX, HTML and CSV which are well-suited for further processing, be it graphing, typesetting, accounting or anything else.

**Metadata**

* homepage URL:  https://www.syntax-k.de/projekte/teapot/
* source URL:  https://www.syntax-k.de/projekte/teapot/ (bottom of page)
* license: GPL3
* platforms: unix, linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147213
