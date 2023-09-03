From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3.pkgs.bokeh: 2.4.3 -> 3.2.2
Date: Sun, 03 Sep 2023 17:49:02 +0000
Message-ID: <252993.c1704362586@nixpkgs.nixlore.dev>
In-Reply-To: <252993@nixpkgs.nixlore.dev>
References: <252993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252993#issuecomment-1704362586
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 252993` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  60 packages marked as broken and skipped:

- openai-full
- openai-full.dist
- pentestgpt
- pentestgpt.dist
- python310Packages.dalle-mini
- python310Packages.dalle-mini.dist
- python310Packages.fastai
- python310Packages.fastai.dist
- python310Packages.gradio
- python310Packages.gradio.dist
- python310Packages.k-diffusion
- python310Packages.k-diffusion.dist
- python310Packages.langchain
- python310Packages.langchain.dist
- python310Packages.optuna
- python310Packages.optuna.dist
- python310Packages.skrl
- python310Packages.skrl.dist
- python310Packages.spacy
- python310Packages.spacy-loggers
- python310Packages.spacy-loggers.dist
- python310Packages.spacy-lookups-data
- python310Packages.spacy-lookups-data.dist
- python310Packages.spacy-transformers
- python310Packages.spacy-transformers.dist
- python310Packages.spacy.dist
- python310Packages.textacy
- python310Packages.textacy.dist
- python310Packages.textnets
- python310Packages.textnets.dist
- python310Packages.wandb
- python310Packages.wandb.dist
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.fastai
- python311Packages.fastai.dist
- python311Packages.gradio
- python311Packages.gradio.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.optuna
- python311Packages.optuna.dist
- python311Packages.skrl
- python311Packages.skrl.dist
- python311Packages.spacy
- python311Packages.spacy-loggers
- python311Packages.spacy-loggers.dist
- python311Packages.spacy-lookups-data
- python311Packages.spacy-lookups-data.dist
- python311Packages.spacy-transformers
- python311Packages.spacy-transformers.dist
- python311Packages.spacy.dist
- python311Packages.textacy
- python311Packages.textacy.dist
- python311Packages.textnets
- python311Packages.textnets.dist
- python311Packages.wandb
- python311Packages.wandb.dist
- tts
- tts.dist

  4 packages failed to build:

- python310Packages.intake
- python310Packages.intake.dist
- python311Packages.intake
- python311Packages.intake.dist

  26 packages built:

- python310Packages.bokeh
- python310Packages.bokeh.dist
- python310Packages.datashader
- python310Packages.datashader.dist
- python310Packages.holoviews
- python310Packages.holoviews.dist
- python310Packages.hvplot
- python310Packages.hvplot.dist
- python310Packages.livelossplot
- python310Packages.livelossplot.dist
- python310Packages.nbsmoke
- python310Packages.nbsmoke.dist
- python310Packages.panel
- python310Packages.panel.dist
- python311Packages.bokeh
- python311Packages.bokeh.dist
- python311Packages.holoviews
- python311Packages.holoviews.dist
- python311Packages.hvplot
- python311Packages.hvplot.dist
- python311Packages.livelossplot
- python311Packages.livelossplot.dist
- python311Packages.nbsmoke
- python311Packages.nbsmoke.dist
- python311Packages.panel
- python311Packages.panel.dist

Error log:
<pre>error: builder for '/nix/store/n596slzzlg09mkg6lgs494ib07ivybij-python3.11-intake-0.7.0.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED intake/source/tests/test_csv.py::test_read_list - assert False
       > FAILED intake/source/tests/test_csv.py::test_read_list_with_glob - assert False
       > FAILED intake/source/tests/test_csv.py::test_to_dask - assert False
       > FAILED intake/source/tests/test_derived.py::test_columns - assert False
       > FAILED intake/source/tests/test_derived.py::test_df_transform - assert False
       > FAILED intake/source/tests/test_derived.py::test_pipeline_apply - intake.source.derived.PipelineStepError: DataFramePipeline source apply ste...
       > ERROR intake/cli/server/tests/test_server.py::test_port_flag - ValueError: port_server did not yield a value
       > ERROR intake/cli/server/tests/test_server.py::test_address_flag - ValueError: address_server did not yield a value
       > = 9 failed, 477 passed, 13 skipped, 39 deselected, 1 xfailed, 3 warnings, 2 errors in 838.82s (0:13:58) =
       > /nix/store/1qxkj91n172qnypdrqdybh4p203nax7g-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/n596slzzlg09mkg6lgs494ib07ivybij-python3.11-intake-0.7.0.drv'.
error: builder for '/nix/store/im8b9nmpn1dm014xg91zyk53fblxw7qn-python3.10-intake-0.7.0.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED intake/source/tests/test_csv.py::test_read_list - assert False
       > FAILED intake/source/tests/test_csv.py::test_read_list_with_glob - assert False
       > FAILED intake/source/tests/test_csv.py::test_to_dask - assert False
       > FAILED intake/source/tests/test_derived.py::test_columns - assert False
       > FAILED intake/source/tests/test_derived.py::test_df_transform - assert False
       > FAILED intake/source/tests/test_derived.py::test_pipeline_apply - intake.source.derived.PipelineStepError: DataFramePipeline source apply ste...
       > ERROR intake/cli/server/tests/test_server.py::test_port_flag - ValueError: port_server did not yield a value
       > ERROR intake/cli/server/tests/test_server.py::test_address_flag - ValueError: address_server did not yield a value
       > = 9 failed, 477 passed, 13 skipped, 39 deselected, 1 xfailed, 3 warnings, 2 errors in 896.34s (0:14:56) =
       > /nix/store/1qxkj91n172qnypdrqdybh4p203nax7g-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/im8b9nmpn1dm014xg91zyk53fblxw7qn-python3.10-intake-0.7.0.drv'.
[1/17/19 built (2 failed), 37 copied (86.9/87.0 MiB), 57.5 MiB DL] building python3.10-datashader-0.15.2 (pytestCheckPhase): .
error: 2 dependencies of derivation '/nix/store/galw092ax8l6vb5x3bfc22dhl252dg6c-review-shell.drv' failed to build
