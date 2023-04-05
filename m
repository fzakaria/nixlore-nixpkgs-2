From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: run deadnix on pkgs/development/python-modules
Date: Wed, 05 Apr 2023 23:43:47 +0000
Message-ID: <224910.patch.2784503e625f@nixpkgs.nixlore.dev>
In-Reply-To: <224910@nixpkgs.nixlore.dev>
References: <224910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224910/commits/2784503e625f1bcbc0ccd6070477f355c1d8ddb9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/adb-shell/default.nix    | 1 -
 pkgs/development/python-modules/afdko/default.nix        | 1 -
 pkgs/development/python-modules/aiobiketrax/default.nix  | 1 -
 .../python-modules/aiohttp-apispec/default.nix           | 2 --
 pkgs/development/python-modules/aiohwenergy/default.nix  | 1 -
 pkgs/development/python-modules/aioimaplib/default.nix   | 1 -
 pkgs/development/python-modules/aioitertools/default.nix | 1 -
 pkgs/development/python-modules/aiolivisi/default.nix    | 1 -
 pkgs/development/python-modules/aioqsw/default.nix       | 1 -
 pkgs/development/python-modules/aiorwlock/default.nix    | 1 -
 pkgs/development/python-modules/aiosenz/default.nix      | 1 -
 pkgs/development/python-modules/ale-py/default.nix       | 3 ---
 pkgs/development/python-modules/amqtt/default.nix        | 1 -
 pkgs/development/python-modules/annexremote/default.nix  | 2 --
 pkgs/development/python-modules/ansible/core.nix         | 1 -
 .../python-modules/antlr4-python3-runtime/default.nix    | 1 -
 pkgs/development/python-modules/anyio/default.nix        | 1 -
 pkgs/development/python-modules/aocd/default.nix         | 1 -
 pkgs/development/python-modules/apache-airflow/yarn.nix  | 2 +-
 pkgs/development/python-modules/aplpy/default.nix        | 1 -
 pkgs/development/python-modules/apptools/default.nix     | 1 -
 pkgs/development/python-modules/argh/default.nix         | 1 -
 pkgs/development/python-modules/arviz/default.nix        | 2 --
 pkgs/development/python-modules/asyncssh/default.nix     | 1 -
 pkgs/development/python-modules/atom/default.nix         | 1 -
 pkgs/development/python-modules/atomman/default.nix      | 1 -
 pkgs/development/python-modules/attrdict/default.nix     | 1 -
 pkgs/development/python-modules/autobahn/default.nix     | 2 --
 .../python-modules/aws-sam-translator/default.nix        | 1 -
 .../azure-mgmt-containerservice/default.nix              | 1 -
 pkgs/development/python-modules/bandit/default.nix       | 1 -
 pkgs/development/python-modules/basemap-data/default.nix | 9 ---------
 pkgs/development/python-modules/basemap/default.nix      | 1 -
 .../python-modules/batchgenerators/default.nix           | 1 -
 pkgs/development/python-modules/bayespy/default.nix      | 2 +-
 pkgs/development/python-modules/bcrypt/3.nix             | 1 -
 pkgs/development/python-modules/bcrypt/default.nix       | 1 -
 pkgs/development/python-modules/beaker/default.nix       | 1 -
 pkgs/development/python-modules/bech32/default.nix       | 1 -
 pkgs/development/python-modules/bencode-py/default.nix   | 1 -
 pkgs/development/python-modules/black/default.nix        | 2 --
 pkgs/development/python-modules/boltztrap2/default.nix   | 1 -
 pkgs/development/python-modules/boto/default.nix         | 1 -
 pkgs/development/python-modules/bpycv/default.nix        | 2 --
 pkgs/development/python-modules/bpython/default.nix      | 1 -
 pkgs/development/python-modules/bravado-core/default.nix | 1 -
 pkgs/development/python-modules/brelpy/default.nix       | 1 -
 pkgs/development/python-modules/brother-ql/default.nix   | 5 +----
 pkgs/development/python-modules/bundlewrap/default.nix   | 1 -
 pkgs/development/python-modules/cairo-lang/default.nix   | 1 -
 pkgs/development/python-modules/case/default.nix         | 1 -
 pkgs/development/python-modules/catalogue/default.nix    | 1 -
 pkgs/development/python-modules/catppuccin/default.nix   | 1 -
 .../python-modules/celery-redbeat/default.nix            | 3 +--
 pkgs/development/python-modules/cfn-lint/default.nix     | 2 --
 pkgs/development/python-modules/chalice/default.nix      | 1 -
 pkgs/development/python-modules/cherrypy/default.nix     | 1 -
 pkgs/development/python-modules/cirq-core/default.nix    | 1 -
 pkgs/development/python-modules/cirq-rigetti/default.nix | 1 -
 pkgs/development/python-modules/cli-helpers/default.nix  | 2 --
 pkgs/development/python-modules/cnvkit/default.nix       | 1 -
 pkgs/development/python-modules/coincurve/default.nix    | 1 -
 pkgs/development/python-modules/connio/default.nix       | 1 -
 .../python-modules/construct-classes/default.nix         | 1 -
 pkgs/development/python-modules/construct/default.nix    | 2 +-
 pkgs/development/python-modules/contextlib2/default.nix  | 1 -
 pkgs/development/python-modules/cookiecutter/default.nix | 2 +-
 pkgs/development/python-modules/cppe/default.nix         | 1 -
 pkgs/development/python-modules/cryptography/default.nix | 2 --
 pkgs/development/python-modules/cssutils/default.nix     | 2 --
 pkgs/development/python-modules/cvxopt/default.nix       | 1 -
 .../development/python-modules/cypherpunkpay/default.nix | 3 +--
 pkgs/development/python-modules/dask/default.nix         | 1 -
 pkgs/development/python-modules/datafusion/default.nix   | 1 -
 pkgs/development/python-modules/datasets/default.nix     | 1 -
 .../python-modules/datasette-template-sql/default.nix    | 1 -
 pkgs/development/python-modules/datatable/default.nix    | 1 -
 pkgs/development/python-modules/dateparser/default.nix   | 1 -
 pkgs/development/python-modules/deepmerge/default.nix    | 1 -
 pkgs/development/python-modules/deltachat/default.nix    | 3 +--
 .../python-modules/devolo-plc-api/default.nix            | 1 -
 .../python-modules/django-anymail/default.nix            | 1 -
 .../python-modules/django-appconf/default.nix            | 1 -
 .../python-modules/django-picklefield/default.nix        | 2 +-
 pkgs/development/python-modules/django/4.nix             | 1 -
 pkgs/development/python-modules/django_silk/default.nix  | 1 -
 pkgs/development/python-modules/dm-haiku/tests.nix       | 3 +--
 pkgs/development/python-modules/dm-sonnet/default.nix    | 1 -
 pkgs/development/python-modules/domeneshop/default.nix   | 3 ---
 pkgs/development/python-modules/duckdb/default.nix       | 1 -
 pkgs/development/python-modules/dugong/default.nix       | 1 -
 pkgs/development/python-modules/durus/default.nix        | 2 +-
 pkgs/development/python-modules/dvc-http/default.nix     | 1 -
 pkgs/development/python-modules/dvclive/default.nix      | 1 -
 .../python-modules/easy-thumbnails/default.nix           | 1 -
 pkgs/development/python-modules/ecs-logging/default.nix  | 1 -
 pkgs/development/python-modules/edlib/default.nix        | 4 +---
 pkgs/development/python-modules/elkm1-lib/default.nix    | 1 -
 pkgs/development/python-modules/emailthreads/default.nix | 2 +-
 pkgs/development/python-modules/entrypoints/default.nix  | 1 -
 pkgs/development/python-modules/envoy-reader/default.nix | 1 -
 pkgs/development/python-modules/evaluate/default.nix     | 1 -
 pkgs/development/python-modules/ezyrb/default.nix        | 1 -
 .../python-modules/farama-notifications/default.nix      | 1 -
 pkgs/development/python-modules/fastai/default.nix       | 1 -
 pkgs/development/python-modules/fastapi/default.nix      | 1 -
 pkgs/development/python-modules/fastcore/default.nix     | 1 -
 pkgs/development/python-modules/fastnumbers/default.nix  | 1 -
 .../python-modules/faust-cchardet/default.nix            | 1 -
 pkgs/development/python-modules/fenics/default.nix       | 1 -
 .../development/python-modules/fiblary3-fork/default.nix | 2 --
 pkgs/development/python-modules/flask-admin/default.nix  | 1 -
 pkgs/development/python-modules/flask-wtf/default.nix    | 1 -
 pkgs/development/python-modules/flax/default.nix         | 1 -
 pkgs/development/python-modules/foolscap/default.nix     | 1 -
 pkgs/development/python-modules/formulaic/default.nix    | 1 -
 pkgs/development/python-modules/fpylll/default.nix       | 3 +--
 pkgs/development/python-modules/ftputil/default.nix      | 1 -
 .../development/python-modules/funcparserlib/default.nix | 1 -
 .../development/python-modules/future-typing/default.nix | 1 -
 .../python-modules/gcs-oauth2-boto-plugin/default.nix    | 2 --
 pkgs/development/python-modules/gensim/default.nix       | 1 -
 pkgs/development/python-modules/geojson/default.nix      | 1 -
 .../python-modules/gevent-socketio/default.nix           | 1 -
 pkgs/development/python-modules/gevent/default.nix       | 1 -
 pkgs/development/python-modules/ghapi/default.nix        | 1 -
 pkgs/development/python-modules/gitpython/default.nix    | 1 -
 .../python-modules/google-auth-oauthlib/default.nix      | 1 -
 pkgs/development/python-modules/gpustat/default.nix      | 1 -
 pkgs/development/python-modules/graphene/default.nix     | 1 -
 pkgs/development/python-modules/graphite-web/default.nix | 1 -
 pkgs/development/python-modules/green/default.nix        | 1 -
 pkgs/development/python-modules/greenlet/default.nix     | 1 -
 pkgs/development/python-modules/gruut/default.nix        | 1 -
 pkgs/development/python-modules/h5netcdf/default.nix     | 1 -
 pkgs/development/python-modules/habanero/default.nix     | 1 -
 pkgs/development/python-modules/hahomematic/default.nix  | 1 -
 pkgs/development/python-modules/heatzypy/default.nix     | 1 -
 pkgs/development/python-modules/holoviews/default.nix    | 4 ----
 .../python-modules/homeassistant-pyozw/default.nix       | 4 ++--
 pkgs/development/python-modules/httpretty/default.nix    | 1 -
 pkgs/development/python-modules/httpx-socks/default.nix  | 2 --
 pkgs/development/python-modules/hy/default.nix           | 2 +-
 pkgs/development/python-modules/hyperion-py/default.nix  | 1 -
 .../python-modules/ibis-framework/default.nix            | 2 --
 pkgs/development/python-modules/ihatemoney/default.nix   | 3 ---
 pkgs/development/python-modules/influxdb/default.nix     | 1 -
 pkgs/development/python-modules/iniconfig/default.nix    | 1 -
 pkgs/development/python-modules/installer/default.nix    | 1 -
 pkgs/development/python-modules/intake/default.nix       | 1 -
 pkgs/development/python-modules/ipython/default.nix      | 1 -
 pkgs/development/python-modules/jaraco-abode/default.nix | 1 -
 pkgs/development/python-modules/jaraco-email/default.nix | 1 -
 pkgs/development/python-modules/jaxlib/bin.nix           | 2 --
 pkgs/development/python-modules/joblib/default.nix       | 1 -
 pkgs/development/python-modules/jpylyzer/default.nix     | 1 -
 pkgs/development/python-modules/junos-eznc/default.nix   | 1 -
 pkgs/development/python-modules/jupyter-lsp/default.nix  | 3 +--
 .../python-modules/jupyter_console/default.nix           | 1 -
 .../python-modules/kaldi-active-grammar/fork.nix         | 2 +-
 pkgs/development/python-modules/kanidm/default.nix       | 1 -
 pkgs/development/python-modules/keyring/default.nix      | 1 -
 pkgs/development/python-modules/keyrings-alt/default.nix | 1 -
 pkgs/development/python-modules/kivy/default.nix         | 3 +--
 pkgs/development/python-modules/klein/default.nix        | 1 -
 pkgs/development/python-modules/labelbox/default.nix     | 1 -
 pkgs/development/python-modules/lark/default.nix         | 1 -
 pkgs/development/python-modules/larynx-train/default.nix | 3 +--
 pkgs/development/python-modules/laszip/default.nix       | 3 ---
 pkgs/development/python-modules/ldaptor/default.nix      | 1 -
 pkgs/development/python-modules/lektor/default.nix       | 1 -
 pkgs/development/python-modules/life360/default.nix      | 1 -
 pkgs/development/python-modules/loguru/default.nix       | 1 -
 pkgs/development/python-modules/luxtronik/default.nix    | 2 --
 pkgs/development/python-modules/m2crypto/default.nix     | 1 -
 .../magic-wormhole-mailbox-server/default.nix            | 2 --
 pkgs/development/python-modules/mahotas/default.nix      | 1 -
 pkgs/development/python-modules/manhole/default.nix      | 3 +--
 .../development/python-modules/mapbox-earcut/default.nix | 1 -
 pkgs/development/python-modules/mat2/default.nix         | 1 -
 pkgs/development/python-modules/matplotlib/default.nix   | 3 ---
 .../development/python-modules/matrix-common/default.nix | 3 +--
 pkgs/development/python-modules/mccabe/default.nix       | 2 --
 .../python-modules/mdx-truly-sane-lists/default.nix      | 1 -
 pkgs/development/python-modules/meep/default.nix         | 3 +--
 pkgs/development/python-modules/meross-iot/default.nix   | 1 -
 pkgs/development/python-modules/meson-python/default.nix | 2 --
 pkgs/development/python-modules/migen/default.nix        | 1 -
 .../python-modules/mitmproxy-wireguard/default.nix       | 1 -
 .../python-modules/mkdocs-exclude/default.nix            | 1 -
 .../development/python-modules/mkdocs-macros/default.nix | 3 ---
 .../python-modules/mkdocs-macros/mkdocs-macros-test.nix  | 2 --
 .../python-modules/mkdocs-material/default.nix           | 1 -
 .../development/python-modules/mkdocs-minify/default.nix | 1 -
 .../python-modules/mkdocs-redirects/default.nix          | 1 -
 .../python-modules/mkdocs-swagger-ui-tag/default.nix     | 1 -
 pkgs/development/python-modules/mlflow/default.nix       | 1 -
 pkgs/development/python-modules/mock/default.nix         | 1 -
 pkgs/development/python-modules/mocket/default.nix       | 1 -
 pkgs/development/python-modules/moto/default.nix         | 1 -
 pkgs/development/python-modules/mpi4py/default.nix       | 2 +-
 pkgs/development/python-modules/mpv/default.nix          | 2 +-
 pkgs/development/python-modules/msgspec/default.nix      | 2 --
 .../python-modules/mysql-connector/default.nix           | 4 +---
 pkgs/development/python-modules/napari-npe2/default.nix  | 1 -
 .../python-modules/napari-plugin-engine/default.nix      | 1 -
 pkgs/development/python-modules/nbconvert/default.nix    | 1 -
 pkgs/development/python-modules/nbval/default.nix        | 1 -
 pkgs/development/python-modules/netmiko/default.nix      | 2 +-
 pkgs/development/python-modules/nianet/default.nix       | 1 -
 pkgs/development/python-modules/nibe/default.nix         | 1 -
 pkgs/development/python-modules/nmapthon2/default.nix    | 1 -
 pkgs/development/python-modules/notebook/default.nix     | 1 -
 pkgs/development/python-modules/numdifftools/default.nix | 1 -
 pkgs/development/python-modules/numpy/default.nix        | 1 -
 pkgs/development/python-modules/nxt-python/default.nix   | 1 -
 .../python-modules/oasatelematics/default.nix            | 1 -
 pkgs/development/python-modules/objsize/default.nix      | 1 -
 pkgs/development/python-modules/okta/default.nix         | 1 -
 .../python-modules/online-judge-api-client/default.nix   | 1 -
 pkgs/development/python-modules/onnx/default.nix         | 2 --
 pkgs/development/python-modules/openapi-core/default.nix | 1 -
 .../python-modules/openapi-schema-validator/default.nix  | 1 -
 .../python-modules/openapi-spec-validator/default.nix    | 1 -
 pkgs/development/python-modules/opencensus/default.nix   | 1 -
 pkgs/development/python-modules/opensfm/default.nix      | 1 -
 .../python-modules/opentimestamps/default.nix            | 1 -
 pkgs/development/python-modules/optax/tests.nix          | 3 +--
 pkgs/development/python-modules/osc-lib/default.nix      | 3 +--
 pkgs/development/python-modules/packbits/default.nix     | 7 +------
 pkgs/development/python-modules/pandas/default.nix       | 4 ----
 pkgs/development/python-modules/papis/default.nix        | 1 -
 .../python-modules/parametrize-from-file/default.nix     | 1 -
 pkgs/development/python-modules/paramiko/default.nix     | 1 -
 pkgs/development/python-modules/parsedmarc/default.nix   | 1 -
 pkgs/development/python-modules/parso/default.nix        | 1 -
 pkgs/development/python-modules/particle/default.nix     | 2 --
 pkgs/development/python-modules/pastescript/default.nix  | 1 -
 pkgs/development/python-modules/path/default.nix         | 1 -
 pkgs/development/python-modules/pathspec/default.nix     | 1 -
 pkgs/development/python-modules/pathy/default.nix        | 1 -
 .../python-modules/pc-ble-driver-py/default.nix          | 1 -
 pkgs/development/python-modules/pcapy-ng/default.nix     | 1 -
 pkgs/development/python-modules/pcodedmp/default.nix     | 1 -
 pkgs/development/python-modules/pdm-pep517/default.nix   | 1 -
 pkgs/development/python-modules/pdoc/default.nix         | 1 -
 pkgs/development/python-modules/pdoc3/default.nix        | 3 +--
 pkgs/development/python-modules/pgsanity/default.nix     | 1 -
 pkgs/development/python-modules/phonemizer/default.nix   | 1 -
 .../piano-transcription-inference/default.nix            | 3 +--
 pkgs/development/python-modules/picobox/default.nix      | 1 -
 pkgs/development/python-modules/pillow-simd/default.nix  | 4 +---
 pkgs/development/python-modules/pillow/default.nix       | 6 +-----
 pkgs/development/python-modules/pillow/generic.nix       | 1 -
 pkgs/development/python-modules/pint-pandas/default.nix  | 1 -
 pkgs/development/python-modules/pipx/default.nix         | 1 -
 .../python-modules/polarizationsolver/default.nix        | 1 -
 pkgs/development/python-modules/pomegranate/default.nix  | 1 -
 pkgs/development/python-modules/potentials/default.nix   | 1 -
 pkgs/development/python-modules/preshed/default.nix      | 1 -
 pkgs/development/python-modules/ptpython/default.nix     | 1 -
 pkgs/development/python-modules/pulumi-aws/default.nix   | 2 --
 pkgs/development/python-modules/pulumi/default.nix       | 1 -
 .../development/python-modules/pure-protobuf/default.nix | 2 --
 .../python-modules/pushover-complete/default.nix         | 1 -
 pkgs/development/python-modules/pushover/default.nix     | 2 +-
 .../python-modules/py-sr25519-bindings/default.nix       | 1 -
 .../python-modules/py-tree-sitter/default.nix            | 1 -
 .../development/python-modules/pyahocorasick/default.nix | 1 -
 pkgs/development/python-modules/pychm/default.nix        | 1 -
 .../development/python-modules/pycryptodomex/default.nix | 2 +-
 pkgs/development/python-modules/pydash/default.nix       | 3 +--
 pkgs/development/python-modules/pydigiham/default.nix    | 2 +-
 pkgs/development/python-modules/pydot/default.nix        | 1 -
 pkgs/development/python-modules/pydub/default.nix        | 1 -
 pkgs/development/python-modules/pyebus/default.nix       | 1 -
 pkgs/development/python-modules/pyefergy/default.nix     | 1 -
 pkgs/development/python-modules/pyexploitdb/default.nix  | 1 -
 .../python-modules/pyhanko-certvalidator/default.nix     | 1 -
 pkgs/development/python-modules/pyinstrument/default.nix | 3 +--
 pkgs/development/python-modules/pykostalpiko/default.nix | 1 -
 pkgs/development/python-modules/pylama/default.nix       | 1 -
 .../python-modules/pylibjpeg-libjpeg/default.nix         | 1 -
 .../development/python-modules/pylink-square/default.nix | 1 -
 pkgs/development/python-modules/pylnk3/default.nix       | 1 -
 pkgs/development/python-modules/pylru/default.nix        | 1 -
 pkgs/development/python-modules/pylsp-mypy/default.nix   | 1 -
 pkgs/development/python-modules/pymedio/default.nix      | 1 -
 pkgs/development/python-modules/pymilter/default.nix     | 2 +-
 pkgs/development/python-modules/pymoo/default.nix        | 1 -
 pkgs/development/python-modules/pymumble/default.nix     | 1 -
 pkgs/development/python-modules/pynacl/default.nix       | 1 -
 pkgs/development/python-modules/pynamodb/default.nix     | 1 -
 pkgs/development/python-modules/pyorthanc/default.nix    | 1 -
 pkgs/development/python-modules/pyosmium/default.nix     | 1 -
 pkgs/development/python-modules/pyproj/default.nix       | 1 -
 .../development/python-modules/pyproject-api/default.nix | 1 -
 pkgs/development/python-modules/pyqt/6.x.nix             | 2 --
 .../development/python-modules/pyqtwebengine/default.nix | 2 +-
 pkgs/development/python-modules/pyquil/default.nix       | 1 -
 pkgs/development/python-modules/pyres/default.nix        | 2 +-
 pkgs/development/python-modules/pyrr/default.nix         | 1 -
 pkgs/development/python-modules/pysaml2/default.nix      | 2 +-
 pkgs/development/python-modules/pysigma/default.nix      | 1 -
 pkgs/development/python-modules/pyspf/default.nix        | 2 +-
 pkgs/development/python-modules/pysptk/default.nix       | 1 -
 pkgs/development/python-modules/pystemmer/default.nix    | 1 -
 pkgs/development/python-modules/pysvn/default.nix        | 1 -
 .../development/python-modules/pytablewriter/default.nix | 1 -
 .../python-modules/pytest-astropy-header/default.nix     | 2 --
 .../python-modules/pytest-asyncio/default.nix            | 3 ---
 .../python-modules/pytest-playwright/default.nix         | 1 -
 .../python-modules/pytest-services/default.nix           | 1 -
 .../python-modules/pytest-testmon/default.nix            | 1 -
 pkgs/development/python-modules/pytest/default.nix       | 1 -
 .../development/python-modules/python-arango/default.nix | 1 -
 pkgs/development/python-modules/python-box/default.nix   | 1 -
 .../development/python-modules/python-daemon/default.nix | 1 -
 .../python-modules/python-family-hub-local/default.nix   | 1 -
 .../python-modules/python-homewizard-energy/default.nix  | 1 -
 pkgs/development/python-modules/python-ldap/default.nix  | 1 -
 pkgs/development/python-modules/python-olm/default.nix   | 2 +-
 .../python-modules/python-xmp-toolkit/default.nix        | 1 -
 pkgs/development/python-modules/pythonfinder/default.nix | 1 -
 .../python-modules/pytorch-lightning/default.nix         | 1 -
 .../python-modules/pyunifiprotect/default.nix            | 1 -
 pkgs/development/python-modules/qiling/default.nix       | 1 -
 pkgs/development/python-modules/qiskit-aer/default.nix   | 1 -
 .../python-modules/qiskit-machine-learning/default.nix   | 1 -
 pkgs/development/python-modules/qiskit-terra/default.nix | 3 +--
 .../python-modules/qscintilla-qt4/default.nix            | 1 -
 .../python-modules/qscintilla-qt5/default.nix            | 2 +-
 .../python-modules/quantum-gateway/default.nix           | 1 -
 pkgs/development/python-modules/qutip/default.nix        | 1 -
 pkgs/development/python-modules/ray/default.nix          | 4 ----
 pkgs/development/python-modules/remi/default.nix         | 3 +--
 pkgs/development/python-modules/reportlab/default.nix    | 2 +-
 .../python-modules/requests-aws4auth/default.nix         | 1 -
 .../development/python-modules/requests-hawk/default.nix | 2 +-
 .../python-modules/requests-toolbelt/default.nix         | 2 --
 pkgs/development/python-modules/requests/default.nix     | 1 -
 pkgs/development/python-modules/riscof/default.nix       | 1 -
 pkgs/development/python-modules/robomachine/default.nix  | 2 +-
 .../robotframework-seleniumlibrary/default.nix           | 2 --
 pkgs/development/python-modules/rollbar/default.nix      | 1 -
 pkgs/development/python-modules/rova/default.nix         | 1 -
 pkgs/development/python-modules/sanic/default.nix        | 1 -
 pkgs/development/python-modules/scikit-build/default.nix | 2 --
 pkgs/development/python-modules/scikit-learn/default.nix | 1 -
 pkgs/development/python-modules/scikit-misc/default.nix  | 1 -
 pkgs/development/python-modules/scikit-rf/default.nix    | 3 +--
 pkgs/development/python-modules/scrapy/default.nix       | 1 -
 .../python-modules/sensor-state-data/default.nix         | 1 -
 pkgs/development/python-modules/sentry-sdk/default.nix   | 4 ----
 pkgs/development/python-modules/serialio/default.nix     | 2 --
 pkgs/development/python-modules/servefile/default.nix    | 3 +--
 pkgs/development/python-modules/sfepy/default.nix        | 3 +--
 pkgs/development/python-modules/sh/default.nix           | 4 ----
 pkgs/development/python-modules/shiv/default.nix         | 3 +--
 pkgs/development/python-modules/signalslot/default.nix   | 3 +--
 pkgs/development/python-modules/sip/default.nix          | 1 -
 pkgs/development/python-modules/sjcl/default.nix         | 1 -
 pkgs/development/python-modules/slack-sdk/default.nix    | 3 +--
 pkgs/development/python-modules/slackclient/default.nix  | 2 --
 .../python-modules/slither-analyzer/default.nix          | 1 -
 pkgs/development/python-modules/sniffio/default.nix      | 1 -
 pkgs/development/python-modules/socksio/default.nix      | 1 -
 pkgs/development/python-modules/softlayer/default.nix    | 1 -
 pkgs/development/python-modules/soupsieve/default.nix    | 1 -
 .../python-modules/spacy-alignments/default.nix          | 1 -
 .../development/python-modules/spacy-loggers/default.nix | 1 -
 .../development/python-modules/spectral-cube/default.nix | 1 -
 .../python-modules/sphinx-autoapi/default.nix            | 1 -
 .../python-modules/sphinx-mdinclude/default.nix          | 1 -
 .../development/python-modules/sphinx-prompt/default.nix | 1 -
 .../python-modules/sphinxcontrib-bayesnet/default.nix    | 2 +-
 .../python-modules/sphinxcontrib-openapi/default.nix     | 1 -
 pkgs/development/python-modules/spsdk/default.nix        | 1 -
 pkgs/development/python-modules/spyder/default.nix       | 4 ----
 .../python-modules/sqlalchemy-jsonfield/default.nix      | 1 -
 pkgs/development/python-modules/sqlalchemy/default.nix   | 7 +------
 pkgs/development/python-modules/sqlite-utils/default.nix | 1 -
 pkgs/development/python-modules/sqltrie/default.nix      | 1 -
 pkgs/development/python-modules/stickytape/default.nix   | 2 --
 pkgs/development/python-modules/streamz/default.nix      | 1 -
 pkgs/development/python-modules/sunweg/default.nix       | 1 -
 pkgs/development/python-modules/swspotify/default.nix    | 1 -
 pkgs/development/python-modules/sybil/default.nix        | 1 -
 pkgs/development/python-modules/tables/default.nix       | 1 -
 pkgs/development/python-modules/taskw/default.nix        | 2 --
 .../python-modules/tesla-wall-connector/default.nix      | 1 -
 pkgs/development/python-modules/testfixtures/default.nix | 1 -
 pkgs/development/python-modules/textx/default.nix        | 5 -----
 pkgs/development/python-modules/theano-pymc/default.nix  | 2 --
 .../development/python-modules/threadpoolctl/default.nix | 1 -
 pkgs/development/python-modules/tidalapi/default.nix     | 1 -
 pkgs/development/python-modules/tololib/default.nix      | 1 -
 pkgs/development/python-modules/tomli-w/default.nix      | 1 -
 pkgs/development/python-modules/tomli/default.nix        | 1 -
 pkgs/development/python-modules/torch/bin.nix            | 1 -
 pkgs/development/python-modules/torch/default.nix        | 4 +---
 pkgs/development/python-modules/torchaudio/bin.nix       | 2 --
 pkgs/development/python-modules/torchlibrosa/default.nix | 3 +--
 pkgs/development/python-modules/tornado/default.nix      | 1 -
 pkgs/development/python-modules/tox/default.nix          | 1 -
 .../python-modules/tplink-omada-client/default.nix       | 1 -
 pkgs/development/python-modules/tpm2-pytss/default.nix   | 2 --
 pkgs/development/python-modules/trainer/default.nix      | 3 ---
 pkgs/development/python-modules/traits/default.nix       | 1 -
 pkgs/development/python-modules/transitions/default.nix  | 1 -
 .../python-modules/transmission-rpc/default.nix          | 1 -
 pkgs/development/python-modules/tweedledum/default.nix   | 1 -
 pkgs/development/python-modules/txtorcon/default.nix     | 4 ----
 pkgs/development/python-modules/typer/default.nix        | 1 -
 .../python-modules/typing-extensions/default.nix         | 1 -
 pkgs/development/python-modules/uamqp/default.nix        | 1 -
 pkgs/development/python-modules/uvloop/default.nix       | 1 -
 pkgs/development/python-modules/variants/default.nix     | 2 --
 pkgs/development/python-modules/vcrpy/default.nix        | 1 -
 pkgs/development/python-modules/vdirsyncer/default.nix   | 1 -
 pkgs/development/python-modules/virtualenv/default.nix   | 2 --
 pkgs/development/python-modules/volvooncall/default.nix  | 1 -
 pkgs/development/python-modules/warlock/default.nix      | 1 -
 pkgs/development/python-modules/watchdog/default.nix     | 1 -
 pkgs/development/python-modules/watchfiles/default.nix   | 2 --
 pkgs/development/python-modules/weasyprint/default.nix   | 1 -
 pkgs/development/python-modules/web3/default.nix         | 1 -
 pkgs/development/python-modules/weboob/default.nix       | 1 -
 pkgs/development/python-modules/webthing-ws/default.nix  | 1 -
 .../python-modules/widgetsnbextension/default.nix        | 1 -
 pkgs/development/python-modules/wifi/default.nix         | 1 -
 pkgs/development/python-modules/wordcloud/default.nix    | 1 -
 pkgs/development/python-modules/wxPython/4.1.nix         | 5 -----
 .../python-modules/xarray-einstats/default.nix           | 1 -
 pkgs/development/python-modules/xdis/default.nix         | 1 -
 pkgs/development/python-modules/xgboost/default.nix      | 3 +--
 pkgs/development/python-modules/xknx/default.nix         | 2 --
 pkgs/development/python-modules/xlib/default.nix         | 1 -
 pkgs/development/python-modules/xyzservices/default.nix  | 1 -
 .../python-modules/z3c-checkversions/default.nix         | 3 +--
 pkgs/development/python-modules/zamg/default.nix         | 1 -
 pkgs/development/python-modules/zeep/default.nix         | 1 -
 pkgs/development/python-modules/zigpy-cc/default.nix     | 1 -
 pkgs/development/python-modules/zigpy-xbee/default.nix   | 1 -
 pkgs/development/python-modules/zimports/default.nix     | 1 -
 445 files changed, 64 insertions(+), 593 deletions(-)

diff --git a/pkgs/development/python-modules/adb-shell/default.nix b/pkgs/development/python-modules/adb-shell/default.nix
index cdd8ff94b893..9d5c0cc65704 100644
--- a/pkgs/development/python-modules/adb-shell/default.nix
+++ b/pkgs/development/python-modules/adb-shell/default.nix
@@ -7,7 +7,6 @@
 , libusb1
 , mock
 , pyasn1
-, pythonAtLeast
 , pycryptodome
 , pytestCheckHook
 , rsa
diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
index c1413ea565a5..3e62a7be13be 100644
--- a/pkgs/development/python-modules/afdko/default.nix
+++ b/pkgs/development/python-modules/afdko/default.nix
@@ -2,7 +2,6 @@
 , stdenv
 , buildPythonPackage
 , fetchPypi
-, fetchpatch
 , pythonOlder
 , fonttools
 , defcon
diff --git a/pkgs/development/python-modules/aiobiketrax/default.nix b/pkgs/development/python-modules/aiobiketrax/default.nix
index f1196c0ce83d..b70d188d7893 100644
--- a/pkgs/development/python-modules/aiobiketrax/default.nix
+++ b/pkgs/development/python-modules/aiobiketrax/default.nix
@@ -5,7 +5,6 @@
 , fetchFromGitHub
 , poetry-core
 , pyjwt
-, pytest-aiohttp
 , pytestCheckHook
 , python-dateutil
 , pythonOlder
diff --git a/pkgs/development/python-modules/aiohttp-apispec/default.nix b/pkgs/development/python-modules/aiohttp-apispec/default.nix
index ea908ff54414..1a9ef0817c0c 100644
--- a/pkgs/development/python-modules/aiohttp-apispec/default.nix
+++ b/pkgs/development/python-modules/aiohttp-apispec/default.nix
@@ -2,9 +2,7 @@
 , aiohttp
 , apispec
 , buildPythonPackage
-, callPackage
 , fetchFromGitHub
-, fetchPypi
 , jinja2
 , packaging
 , pytest-aiohttp
diff --git a/pkgs/development/python-modules/aiohwenergy/default.nix b/pkgs/development/python-modules/aiohwenergy/default.nix
index fb4d89adab51..f52bbb63a637 100644
--- a/pkgs/development/python-modules/aiohwenergy/default.nix
+++ b/pkgs/development/python-modules/aiohwenergy/default.nix
@@ -2,7 +2,6 @@
 , aiohttp
 , buildPythonPackage
 , fetchFromGitHub
-, pytestCheckHook
 , pythonOlder
 }:
 
diff --git a/pkgs/development/python-modules/aioimaplib/default.nix b/pkgs/development/python-modules/aioimaplib/default.nix
index b577abf37c8d..f66e217ac537 100644
--- a/pkgs/development/python-modules/aioimaplib/default.nix
+++ b/pkgs/development/python-modules/aioimaplib/default.nix
@@ -1,6 +1,5 @@
 { lib
 , pythonOlder
-, pythonAtLeast
 , asynctest
 , buildPythonPackage
 , docutils
diff --git a/pkgs/development/python-modules/aioitertools/default.nix b/pkgs/development/python-modules/aioitertools/default.nix
index 6fdc7dfd4d62..dffa97b77ff9 100644
--- a/pkgs/development/python-modules/aioitertools/default.nix
+++ b/pkgs/development/python-modules/aioitertools/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, fetchpatch
 , fetchPypi
 , pythonOlder
 
diff --git a/pkgs/development/python-modules/aiolivisi/default.nix b/pkgs/development/python-modules/aiolivisi/default.nix
index 1cad96a9425b..9b0d183b811b 100644
--- a/pkgs/development/python-modules/aiolivisi/default.nix
+++ b/pkgs/development/python-modules/aiolivisi/default.nix
@@ -3,7 +3,6 @@
 , buildPythonPackage
 , fetchPypi
 , pydantic
-, pytestCheckHook
 , pythonOlder
 , websockets
 }:
diff --git a/pkgs/development/python-modules/aioqsw/default.nix b/pkgs/development/python-modules/aioqsw/default.nix
index d2ba97374014..c514b70ad1f3 100644
--- a/pkgs/development/python-modules/aioqsw/default.nix
+++ b/pkgs/development/python-modules/aioqsw/default.nix
@@ -2,7 +2,6 @@
 , aiohttp
 , buildPythonPackage
 , fetchFromGitHub
-, pytestCheckHook
 , pythonOlder
 }:
 
diff --git a/pkgs/development/python-modules/aiorwlock/default.nix b/pkgs/development/python-modules/aiorwlock/default.nix
index f959ec734ef5..f6508c0792d0 100644
--- a/pkgs/development/python-modules/aiorwlock/default.nix
+++ b/pkgs/development/python-modules/aiorwlock/default.nix
@@ -2,7 +2,6 @@
 , fetchPypi
 , lib
 , pytest-asyncio
-, pytest-cov
 , pytestCheckHook
 }:
 
diff --git a/pkgs/development/python-modules/aiosenz/default.nix b/pkgs/development/python-modules/aiosenz/default.nix
index cddb2f37071f..0d38ad806fa6 100644
--- a/pkgs/development/python-modules/aiosenz/default.nix
+++ b/pkgs/development/python-modules/aiosenz/default.nix
@@ -3,7 +3,6 @@
 , buildPythonPackage
 , fetchFromGitHub
 , httpx
-, pytestCheckHook
 , pythonOlder
 , setuptools
 }:
diff --git a/pkgs/development/python-modules/ale-py/default.nix b/pkgs/development/python-modules/ale-py/default.nix
index 0b5d9649f476..f8ebfd41d349 100644
--- a/pkgs/development/python-modules/ale-py/default.nix
+++ b/pkgs/development/python-modules/ale-py/default.nix
@@ -2,16 +2,13 @@
 , SDL2
 , cmake
 , fetchFromGitHub
-, git
 , gym
 , importlib-metadata
 , importlib-resources
 , lib
-, ninja
 , numpy
 , pybind11
 , pytestCheckHook
-, python
 , pythonOlder
 , setuptools
 , stdenv
diff --git a/pkgs/development/python-modules/amqtt/default.nix b/pkgs/development/python-modules/amqtt/default.nix
index 9da8d6f204ba..0dff600bf772 100644
--- a/pkgs/development/python-modules/amqtt/default.nix
+++ b/pkgs/development/python-modules/amqtt/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , docopt
 , fetchFromGitHub
-, fetchpatch
 , hypothesis
 , passlib
 , poetry-core
diff --git a/pkgs/development/python-modules/annexremote/default.nix b/pkgs/development/python-modules/annexremote/default.nix
index 46e937eb8dae..d9eada96a8e8 100644
--- a/pkgs/development/python-modules/annexremote/default.nix
+++ b/pkgs/development/python-modules/annexremote/default.nix
@@ -1,8 +1,6 @@
 { lib
-, isPy3k
 , buildPythonPackage
 , fetchFromGitHub
-, pytestCheckHook
 , nose
 , pythonOlder
 }:
diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index 8f8e98ca6496..6a8ab6d373f0 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -1,5 +1,4 @@
 { lib
-, callPackage
 , buildPythonPackage
 , fetchPypi
 , installShellFiles
diff --git a/pkgs/development/python-modules/antlr4-python3-runtime/default.nix b/pkgs/development/python-modules/antlr4-python3-runtime/default.nix
index 4f5f25d0159b..7bde2d87528c 100644
--- a/pkgs/development/python-modules/antlr4-python3-runtime/default.nix
+++ b/pkgs/development/python-modules/antlr4-python3-runtime/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, isPy3k
 , python
 , antlr4 }:
 
diff --git a/pkgs/development/python-modules/anyio/default.nix b/pkgs/development/python-modules/anyio/default.nix
index 83b5d27655c7..a7ea9ab01213 100644
--- a/pkgs/development/python-modules/anyio/default.nix
+++ b/pkgs/development/python-modules/anyio/default.nix
@@ -2,7 +2,6 @@
 , lib
 , buildPythonPackage
 , fetchFromGitHub
-, fetchpatch
 , pythonOlder
 , setuptools
 , setuptools-scm
diff --git a/pkgs/development/python-modules/aocd/default.nix b/pkgs/development/python-modules/aocd/default.nix
index b58c31ea7320..353e209988f5 100644
--- a/pkgs/development/python-modules/aocd/default.nix
+++ b/pkgs/development/python-modules/aocd/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , buildPythonPackage
 , fetchFromGitHub
 , requests
diff --git a/pkgs/development/python-modules/apache-airflow/yarn.nix b/pkgs/development/python-modules/apache-airflow/yarn.nix
index 956930b71c9c..430b355fa37c 100644
--- a/pkgs/development/python-modules/apache-airflow/yarn.nix
+++ b/pkgs/development/python-modules/apache-airflow/yarn.nix
@@ -1,4 +1,4 @@
-{ fetchurl, fetchgit, linkFarm, runCommand, gnutar }: rec {
+{ fetchurl, linkFarm, gnutar }: rec {
   offline_cache = linkFarm "offline" packages;
   packages = [
     {
diff --git a/pkgs/development/python-modules/aplpy/default.nix b/pkgs/development/python-modules/aplpy/default.nix
index 6254a902eeab..272b4e7b71ef 100644
--- a/pkgs/development/python-modules/aplpy/default.nix
+++ b/pkgs/development/python-modules/aplpy/default.nix
@@ -3,7 +3,6 @@
 , astropy-helpers
 , buildPythonPackage
 , cython
-, fetchpatch
 , fetchPypi
 , matplotlib
 , numpy
diff --git a/pkgs/development/python-modules/apptools/default.nix b/pkgs/development/python-modules/apptools/default.nix
index 0905100a2bae..091d743ae4f9 100644
--- a/pkgs/development/python-modules/apptools/default.nix
+++ b/pkgs/development/python-modules/apptools/default.nix
@@ -6,7 +6,6 @@
 , importlib-resources
 , pandas
 , pytestCheckHook
-, pythonAtLeast
 , pythonOlder
 , tables
 , traits
diff --git a/pkgs/development/python-modules/argh/default.nix b/pkgs/development/python-modules/argh/default.nix
index 556d26b29f08..32ae61310363 100644
--- a/pkgs/development/python-modules/argh/default.nix
+++ b/pkgs/development/python-modules/argh/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, fetchpatch
 , flit-core
 , iocapture
 , mock
diff --git a/pkgs/development/python-modules/arviz/default.nix b/pkgs/development/python-modules/arviz/default.nix
index bf8c08664f94..91c56b66a465 100644
--- a/pkgs/development/python-modules/arviz/default.nix
+++ b/pkgs/development/python-modules/arviz/default.nix
@@ -7,13 +7,11 @@
 , numba
 , numpy
 , pandas
-, pytest
 , setuptools
 , cloudpickle
 , pytestCheckHook
 , scipy
 , packaging
-, typing-extensions
 , pythonOlder
 , xarray
 , xarray-einstats
diff --git a/pkgs/development/python-modules/asyncssh/default.nix b/pkgs/development/python-modules/asyncssh/default.nix
index 0e95beec83e0..3c539518822f 100644
--- a/pkgs/development/python-modules/asyncssh/default.nix
+++ b/pkgs/development/python-modules/asyncssh/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , bcrypt
 , buildPythonPackage
 , cryptography
diff --git a/pkgs/development/python-modules/atom/default.nix b/pkgs/development/python-modules/atom/default.nix
index 13a3a8157388..fed5ad54ad86 100644
--- a/pkgs/development/python-modules/atom/default.nix
+++ b/pkgs/development/python-modules/atom/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchFromGitHub
 , setuptools-scm
-, future
 , cppy
 , pytestCheckHook
 , pythonOlder
diff --git a/pkgs/development/python-modules/atomman/default.nix b/pkgs/development/python-modules/atomman/default.nix
index 1b71b66a63c9..b4e72e6f482e 100644
--- a/pkgs/development/python-modules/atomman/default.nix
+++ b/pkgs/development/python-modules/atomman/default.nix
@@ -14,7 +14,6 @@
 , pytest
 , pytestCheckHook
 , pythonOlder
-, pythonAtLeast
 , requests
 , scipy
 , setuptools
diff --git a/pkgs/development/python-modules/attrdict/default.nix b/pkgs/development/python-modules/attrdict/default.nix
index 4054fbd78b68..b7be30f227d0 100644
--- a/pkgs/development/python-modules/attrdict/default.nix
+++ b/pkgs/development/python-modules/attrdict/default.nix
@@ -4,7 +4,6 @@
 , coverage
 , pythonOlder
 , nose
-, pytestCheckHook
 , six
 }:
 
diff --git a/pkgs/development/python-modules/autobahn/default.nix b/pkgs/development/python-modules/autobahn/default.nix
index d3b024ef71fa..9ae500b82345 100644
--- a/pkgs/development/python-modules/autobahn/default.nix
+++ b/pkgs/development/python-modules/autobahn/default.nix
@@ -11,7 +11,6 @@
 , cryptography
 , ecdsa
 , eth-abi
-, eth-account
 , flatbuffers
 , jinja2
 , hkdf
@@ -36,7 +35,6 @@
 , rlp
 , service-identity
 , spake2
-, twisted
 , txaio
 , ujson
   # , web3
diff --git a/pkgs/development/python-modules/aws-sam-translator/default.nix b/pkgs/development/python-modules/aws-sam-translator/default.nix
index 3494ce92dddc..335aadea171f 100644
--- a/pkgs/development/python-modules/aws-sam-translator/default.nix
+++ b/pkgs/development/python-modules/aws-sam-translator/default.nix
@@ -4,7 +4,6 @@
 , fetchFromGitHub
 , fetchpatch
 , jsonschema
-, mock
 , parameterized
 , pydantic
 , pytest-env
diff --git a/pkgs/development/python-modules/azure-mgmt-containerservice/default.nix b/pkgs/development/python-modules/azure-mgmt-containerservice/default.nix
index f1c8f0bb54d0..5e08c2756936 100644
--- a/pkgs/development/python-modules/azure-mgmt-containerservice/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-containerservice/default.nix
@@ -5,7 +5,6 @@
 , msrestazure
 , azure-common
 , azure-mgmt-core
-, azure-mgmt-nspkg
 , pythonOlder
 }:
 
diff --git a/pkgs/development/python-modules/bandit/default.nix b/pkgs/development/python-modules/bandit/default.nix
index 79c19ba765b2..45e9b07fe163 100644
--- a/pkgs/development/python-modules/bandit/default.nix
+++ b/pkgs/development/python-modules/bandit/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, isPy3k
 , pythonOlder
 , gitpython
 , pbr
diff --git a/pkgs/development/python-modules/basemap-data/default.nix b/pkgs/development/python-modules/basemap-data/default.nix
index ebdbbe4d1594..903fd8188b1e 100644
--- a/pkgs/development/python-modules/basemap-data/default.nix
+++ b/pkgs/development/python-modules/basemap-data/default.nix
@@ -1,15 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchFromGitHub
-, pythonAtLeast
 , basemap
-, cython
-, geos
-, numpy
-, matplotlib
-, pyproj
-, pyshp
-, python
 , setuptools
 }:
 
diff --git a/pkgs/development/python-modules/basemap/default.nix b/pkgs/development/python-modules/basemap/default.nix
index 07ebb4ebc475..83793935517a 100644
--- a/pkgs/development/python-modules/basemap/default.nix
+++ b/pkgs/development/python-modules/basemap/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pythonAtLeast
 , basemap-data
 , cython
 , geos
diff --git a/pkgs/development/python-modules/batchgenerators/default.nix b/pkgs/development/python-modules/batchgenerators/default.nix
index 9e0c81570445..46c3ea87ecfd 100644
--- a/pkgs/development/python-modules/batchgenerators/default.nix
+++ b/pkgs/development/python-modules/batchgenerators/default.nix
@@ -6,7 +6,6 @@
 , future
 , numpy
 , pillow
-, fetchpatch
 , scipy
 , scikit-learn
 , scikitimage
diff --git a/pkgs/development/python-modules/bayespy/default.nix b/pkgs/development/python-modules/bayespy/default.nix
index ff3d8cfce2c3..549ec5182647 100644
--- a/pkgs/development/python-modules/bayespy/default.nix
+++ b/pkgs/development/python-modules/bayespy/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, buildPythonPackage, fetchPypi, pythonOlder
+{ lib, buildPythonPackage, fetchPypi, pythonOlder
 , pytestCheckHook, nose, glibcLocales, fetchpatch
 , numpy, scipy, matplotlib, h5py }:
 
diff --git a/pkgs/development/python-modules/bcrypt/3.nix b/pkgs/development/python-modules/bcrypt/3.nix
index fec467f983cc..e2e7e36491fe 100644
--- a/pkgs/development/python-modules/bcrypt/3.nix
+++ b/pkgs/development/python-modules/bcrypt/3.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , setuptools
-, isPyPy
 , fetchPypi
 , pythonOlder
 , cffi
diff --git a/pkgs/development/python-modules/bcrypt/default.nix b/pkgs/development/python-modules/bcrypt/default.nix
index adde33b70f6d..28e2b798b22c 100644
--- a/pkgs/development/python-modules/bcrypt/default.nix
+++ b/pkgs/development/python-modules/bcrypt/default.nix
@@ -3,7 +3,6 @@
 , rustPlatform
 , setuptools
 , setuptools-rust
-, isPyPy
 , fetchPypi
 , pythonOlder
 , cffi
diff --git a/pkgs/development/python-modules/beaker/default.nix b/pkgs/development/python-modules/beaker/default.nix
index 58f7515c10d6..38ab3decf1d1 100644
--- a/pkgs/development/python-modules/beaker/default.nix
+++ b/pkgs/development/python-modules/beaker/default.nix
@@ -14,7 +14,6 @@
 , pycrypto
 , cryptography
 , isPy27
-, isPy3k
 , funcsigs ? null
 , pycryptopp ? null
 }:
diff --git a/pkgs/development/python-modules/bech32/default.nix b/pkgs/development/python-modules/bech32/default.nix
index 43fc00ee0105..ec207633020e 100644
--- a/pkgs/development/python-modules/bech32/default.nix
+++ b/pkgs/development/python-modules/bech32/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, pytestCheckHook
 , pythonOlder
 }:
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/bencode-py/default.nix b/pkgs/development/python-modules/bencode-py/default.nix
index 4a2dfc5c320f..b50b834cc994 100644
--- a/pkgs/development/python-modules/bencode-py/default.nix
+++ b/pkgs/development/python-modules/bencode-py/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  python,
   pbr,
   pytestCheckHook,
 }:
diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
index 7ae36bc2c549..f9b707c050ec 100644
--- a/pkgs/development/python-modules/black/default.nix
+++ b/pkgs/development/python-modules/black/default.nix
@@ -5,7 +5,6 @@
 , pythonOlder
 , pytestCheckHook
 , aiohttp
-, aiohttp-cors
 , click
 , colorama
 , hatch-fancy-pypi-readme
@@ -19,7 +18,6 @@
 , platformdirs
 , tokenize-rt
 , tomli
-, typed-ast
 , typing-extensions
 , uvloop
 }:
diff --git a/pkgs/development/python-modules/boltztrap2/default.nix b/pkgs/development/python-modules/boltztrap2/default.nix
index 04cf75a76d1f..302064218a9e 100644
--- a/pkgs/development/python-modules/boltztrap2/default.nix
+++ b/pkgs/development/python-modules/boltztrap2/default.nix
@@ -7,7 +7,6 @@
 , matplotlib
 , ase
 , netcdf4
-, pytest
 , pythonOlder
 , cython
 , cmake
diff --git a/pkgs/development/python-modules/boto/default.nix b/pkgs/development/python-modules/boto/default.nix
index 8d4d8255b953..9c7588e2c4cb 100644
--- a/pkgs/development/python-modules/boto/default.nix
+++ b/pkgs/development/python-modules/boto/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, pythonAtLeast
 , python
 , nose
 , mock
diff --git a/pkgs/development/python-modules/bpycv/default.nix b/pkgs/development/python-modules/bpycv/default.nix
index 03aef9fd6dfe..aaeb34c0a4ce 100644
--- a/pkgs/development/python-modules/bpycv/default.nix
+++ b/pkgs/development/python-modules/bpycv/default.nix
@@ -2,8 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , fetchFromGitHub
-, fetchurl
-, writeText
 , blender
 , minexr
 , beautifulsoup4
diff --git a/pkgs/development/python-modules/bpython/default.nix b/pkgs/development/python-modules/bpython/default.nix
index beb3d86cb70c..c28e3f70a11e 100644
--- a/pkgs/development/python-modules/bpython/default.nix
+++ b/pkgs/development/python-modules/bpython/default.nix
@@ -11,7 +11,6 @@
 , pyperclip
 , pyxdg
 , requests
-, substituteAll
 , typing-extensions
 , urwid
 , watchdog
diff --git a/pkgs/development/python-modules/bravado-core/default.nix b/pkgs/development/python-modules/bravado-core/default.nix
index 7f34a3c48bc7..d6b20581fdee 100644
--- a/pkgs/development/python-modules/bravado-core/default.nix
+++ b/pkgs/development/python-modules/bravado-core/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , buildPythonPackage
 , fetchFromGitHub
 , pythonOlder
diff --git a/pkgs/development/python-modules/brelpy/default.nix b/pkgs/development/python-modules/brelpy/default.nix
index 83d5946c54b8..fcd5d94640b6 100644
--- a/pkgs/development/python-modules/brelpy/default.nix
+++ b/pkgs/development/python-modules/brelpy/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , pycryptodome
-, pygithub
 , pythonOlder
 }:
 
diff --git a/pkgs/development/python-modules/brother-ql/default.nix b/pkgs/development/python-modules/brother-ql/default.nix
index c7b727c73a5f..86133305fca6 100644
--- a/pkgs/development/python-modules/brother-ql/default.nix
+++ b/pkgs/development/python-modules/brother-ql/default.nix
@@ -1,12 +1,9 @@
-{ stdenv
-, fetchPypi
+{ fetchPypi
 , buildPythonPackage
 , future
 , packbits
 , pillow
 , pyusb
-, pytest
-, mock
 , click
 , attrs
 , lib
diff --git a/pkgs/development/python-modules/bundlewrap/default.nix b/pkgs/development/python-modules/bundlewrap/default.nix
index 8710f3bb049f..83a84bff449b 100644
--- a/pkgs/development/python-modules/bundlewrap/default.nix
+++ b/pkgs/development/python-modules/bundlewrap/default.nix
@@ -6,7 +6,6 @@
 , jinja2
 , mako
 , passlib
-, pytest
 , pyyaml
 , requests
 , rtoml
diff --git a/pkgs/development/python-modules/cairo-lang/default.nix b/pkgs/development/python-modules/cairo-lang/default.nix
index d183b607b31a..064aba845f93 100644
--- a/pkgs/development/python-modules/cairo-lang/default.nix
+++ b/pkgs/development/python-modules/cairo-lang/default.nix
@@ -17,7 +17,6 @@
 , numpy
 , pipdeptree
 , prometheus-client
-, pytest
 , pytest-asyncio
 , pytestCheckHook
 , pythonOlder
diff --git a/pkgs/development/python-modules/case/default.nix b/pkgs/development/python-modules/case/default.nix
index 36efc1aab3bc..b74620e2f8c9 100644
--- a/pkgs/development/python-modules/case/default.nix
+++ b/pkgs/development/python-modules/case/default.nix
@@ -3,7 +3,6 @@
 , fetchPypi
 , nose
 , pythonOlder
-, pytestCheckHook
 , six
 }:
 
diff --git a/pkgs/development/python-modules/catalogue/default.nix b/pkgs/development/python-modules/catalogue/default.nix
index e1c1fed3bfdd..8a2650ae9530 100644
--- a/pkgs/development/python-modules/catalogue/default.nix
+++ b/pkgs/development/python-modules/catalogue/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , pytestCheckHook
-, pythonAtLeast
 , pythonOlder
 , typing-extensions
 , zipp
diff --git a/pkgs/development/python-modules/catppuccin/default.nix b/pkgs/development/python-modules/catppuccin/default.nix
index 5a53233fff87..750b7c725ed9 100644
--- a/pkgs/development/python-modules/catppuccin/default.nix
+++ b/pkgs/development/python-modules/catppuccin/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, python
 , pygments
 }:
 
diff --git a/pkgs/development/python-modules/celery-redbeat/default.nix b/pkgs/development/python-modules/celery-redbeat/default.nix
index c3c4aa69dfd9..aef924567ecc 100644
--- a/pkgs/development/python-modules/celery-redbeat/default.nix
+++ b/pkgs/development/python-modules/celery-redbeat/default.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, lib
+{ lib
 , buildPythonPackage
 , fetchFromGitHub
 , python-dateutil
diff --git a/pkgs/development/python-modules/cfn-lint/default.nix b/pkgs/development/python-modules/cfn-lint/default.nix
index 9c44a4f4b6b6..f572f990110b 100644
--- a/pkgs/development/python-modules/cfn-lint/default.nix
+++ b/pkgs/development/python-modules/cfn-lint/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pythonOlder
 , aws-sam-translator
 , jschema-to-python
 , jsonpatch
@@ -10,7 +9,6 @@
 , networkx
 , pyyaml
 , sarif-om
-, setuptools
 , six
 , mock
 , pydot
diff --git a/pkgs/development/python-modules/chalice/default.nix b/pkgs/development/python-modules/chalice/default.nix
index 94145c938cb0..95877ebadaf0 100644
--- a/pkgs/development/python-modules/chalice/default.nix
+++ b/pkgs/development/python-modules/chalice/default.nix
@@ -11,7 +11,6 @@
 , mypy-extensions
 , pip
 , pytestCheckHook
-, pythonOlder
 , pyyaml
 , requests
 , setuptools
diff --git a/pkgs/development/python-modules/cherrypy/default.nix b/pkgs/development/python-modules/cherrypy/default.nix
index 631b4e82044f..a3584b543a5f 100644
--- a/pkgs/development/python-modules/cherrypy/default.nix
+++ b/pkgs/development/python-modules/cherrypy/default.nix
@@ -13,7 +13,6 @@
 , pytest-services
 , pytestCheckHook
 , python-memcached
-, pythonAtLeast
 , pythonOlder
 , requests-toolbelt
 , routes
diff --git a/pkgs/development/python-modules/cirq-core/default.nix b/pkgs/development/python-modules/cirq-core/default.nix
index c37e60c9ac86..150bef4d0f3d 100644
--- a/pkgs/development/python-modules/cirq-core/default.nix
+++ b/pkgs/development/python-modules/cirq-core/default.nix
@@ -3,7 +3,6 @@
 , buildPythonPackage
 , pythonOlder
 , fetchFromGitHub
-, fetchpatch
 , duet
 , matplotlib
 , networkx
diff --git a/pkgs/development/python-modules/cirq-rigetti/default.nix b/pkgs/development/python-modules/cirq-rigetti/default.nix
index b3bd2d3a0549..02d77bfd9daa 100644
--- a/pkgs/development/python-modules/cirq-rigetti/default.nix
+++ b/pkgs/development/python-modules/cirq-rigetti/default.nix
@@ -1,6 +1,5 @@
 { buildPythonPackage
 , cirq-core
-, requests
 , pytestCheckHook
 , attrs
 , certifi
diff --git a/pkgs/development/python-modules/cli-helpers/default.nix b/pkgs/development/python-modules/cli-helpers/default.nix
index a6b2ba5e9f11..b297be8566f8 100644
--- a/pkgs/development/python-modules/cli-helpers/default.nix
+++ b/pkgs/development/python-modules/cli-helpers/default.nix
@@ -2,13 +2,11 @@
 , buildPythonPackage
 , fetchPypi
 , pythonOlder
-, backports_csv
 , configobj
 , mock
 , pytestCheckHook
 , pygments
 , tabulate
-, terminaltables
 , wcwidth
 }:
 
diff --git a/pkgs/development/python-modules/cnvkit/default.nix b/pkgs/development/python-modules/cnvkit/default.nix
index 35195b1db529..e5dc9af0ce78 100644
--- a/pkgs/development/python-modules/cnvkit/default.nix
+++ b/pkgs/development/python-modules/cnvkit/default.nix
@@ -1,6 +1,5 @@
 { lib
 , fetchFromGitHub
-, fetchpatch
 , rPackages
 , buildPythonPackage
 , biopython
diff --git a/pkgs/development/python-modules/coincurve/default.nix b/pkgs/development/python-modules/coincurve/default.nix
index e7a07a8572e1..a5ee744760e4 100644
--- a/pkgs/development/python-modules/coincurve/default.nix
+++ b/pkgs/development/python-modules/coincurve/default.nix
@@ -8,7 +8,6 @@
 , libtool
 , pkg-config
 , pytestCheckHook
-, python
 , pythonOlder
 , secp256k1
 }:
diff --git a/pkgs/development/python-modules/connio/default.nix b/pkgs/development/python-modules/connio/default.nix
index 14574ab9da33..30c26415f968 100644
--- a/pkgs/development/python-modules/connio/default.nix
+++ b/pkgs/development/python-modules/connio/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pytestCheckHook
 , pythonOlder
 , serialio
 , sockio
diff --git a/pkgs/development/python-modules/construct-classes/default.nix b/pkgs/development/python-modules/construct-classes/default.nix
index 386c386ef42f..1321a893bcbb 100644
--- a/pkgs/development/python-modules/construct-classes/default.nix
+++ b/pkgs/development/python-modules/construct-classes/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , buildPythonPackage
 , fetchFromGitHub
 , poetry-core
diff --git a/pkgs/development/python-modules/construct/default.nix b/pkgs/development/python-modules/construct/default.nix
index f7e5616d4cde..678bf3048f5a 100644
--- a/pkgs/development/python-modules/construct/default.nix
+++ b/pkgs/development/python-modules/construct/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, buildPythonPackage, fetchFromGitHub, pythonOlder
-, pytestCheckHook, pytest-benchmark, numpy, arrow, ruamel-yaml
+, pytestCheckHook, numpy, arrow, ruamel-yaml
 , lz4, cloudpickle
 }:
 
diff --git a/pkgs/development/python-modules/contextlib2/default.nix b/pkgs/development/python-modules/contextlib2/default.nix
index b5ea34675f69..e92d933e039b 100644
--- a/pkgs/development/python-modules/contextlib2/default.nix
+++ b/pkgs/development/python-modules/contextlib2/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, python
 , pythonOlder
 , unittestCheckHook
 }:
diff --git a/pkgs/development/python-modules/cookiecutter/default.nix b/pkgs/development/python-modules/cookiecutter/default.nix
index 8f764f4d5ddc..6ca17672413d 100644
--- a/pkgs/development/python-modules/cookiecutter/default.nix
+++ b/pkgs/development/python-modules/cookiecutter/default.nix
@@ -1,6 +1,6 @@
 { lib, buildPythonPackage, fetchPypi, isPyPy
 , pytest, pytest-cov, pytest-mock, freezegun
-, jinja2, future, binaryornot, click, jinja2-time, requests
+, jinja2, binaryornot, click, jinja2-time, requests
 , python-slugify
 , pyyaml
 }:
diff --git a/pkgs/development/python-modules/cppe/default.nix b/pkgs/development/python-modules/cppe/default.nix
index 9fa87ab806ad..664e281e1f12 100644
--- a/pkgs/development/python-modules/cppe/default.nix
+++ b/pkgs/development/python-modules/cppe/default.nix
@@ -4,7 +4,6 @@
 , cmake
 , cppe
 , eigen
-, python
 , pybind11
 , numpy
 , h5py
diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
index ba2407923f33..d72028d75942 100644
--- a/pkgs/development/python-modules/cryptography/default.nix
+++ b/pkgs/development/python-modules/cryptography/default.nix
@@ -7,8 +7,6 @@
 , setuptools-rust
 , openssl
 , Security
-, packaging
-, six
 , isPyPy
 , cffi
 , pytestCheckHook
diff --git a/pkgs/development/python-modules/cssutils/default.nix b/pkgs/development/python-modules/cssutils/default.nix
index 0f37366ed7f2..9f9252a962b6 100644
--- a/pkgs/development/python-modules/cssutils/default.nix
+++ b/pkgs/development/python-modules/cssutils/default.nix
@@ -1,8 +1,6 @@
 { lib
 , buildPythonPackage
-, pythonAtLeast
 , pythonOlder
-, fetchpatch
 , fetchPypi
 , setuptools
 , setuptools-scm
diff --git a/pkgs/development/python-modules/cvxopt/default.nix b/pkgs/development/python-modules/cvxopt/default.nix
index 8c1da0f7f5c4..ad927a3a3606 100644
--- a/pkgs/development/python-modules/cvxopt/default.nix
+++ b/pkgs/development/python-modules/cvxopt/default.nix
@@ -3,7 +3,6 @@
 , buildPythonPackage
 , fetchPypi
 , isPyPy
-, python
 , openblas
 , blas
 , lapack # build segfaults with 64-bit blas
diff --git a/pkgs/development/python-modules/cypherpunkpay/default.nix b/pkgs/development/python-modules/cypherpunkpay/default.nix
index 0ee8de93280e..68c3e3ed9eb8 100644
--- a/pkgs/development/python-modules/cypherpunkpay/default.nix
+++ b/pkgs/development/python-modules/cypherpunkpay/default.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, lib
+{ lib
 , buildPythonPackage
 , fetchFromGitHub
 , poetry-core
diff --git a/pkgs/development/python-modules/dask/default.nix b/pkgs/development/python-modules/dask/default.nix
index c6e9a1b9eff5..85a2b7b60880 100644
--- a/pkgs/development/python-modules/dask/default.nix
+++ b/pkgs/development/python-modules/dask/default.nix
@@ -8,7 +8,6 @@
 , distributed
 , fastparquet
 , fetchFromGitHub
-, fetchpatch
 , fsspec
 , jinja2
 , numpy
diff --git a/pkgs/development/python-modules/datafusion/default.nix b/pkgs/development/python-modules/datafusion/default.nix
index 00c72615d746..774ce1539f3c 100644
--- a/pkgs/development/python-modules/datafusion/default.nix
+++ b/pkgs/development/python-modules/datafusion/default.nix
@@ -1,6 +1,5 @@
 { lib
 , stdenv
-, fetchurl
 , buildPythonPackage
 , fetchPypi
 , fetchFromGitHub
diff --git a/pkgs/development/python-modules/datasets/default.nix b/pkgs/development/python-modules/datasets/default.nix
index 31dea13d9819..2d259a06375a 100644
--- a/pkgs/development/python-modules/datasets/default.nix
+++ b/pkgs/development/python-modules/datasets/default.nix
@@ -3,7 +3,6 @@
 , buildPythonPackage
 , dill
 , fetchFromGitHub
-, fetchpatch
 , fsspec
 , huggingface-hub
 , importlib-metadata
diff --git a/pkgs/development/python-modules/datasette-template-sql/default.nix b/pkgs/development/python-modules/datasette-template-sql/default.nix
index a4ba47add5cf..1a3b88d5b05b 100644
--- a/pkgs/development/python-modules/datasette-template-sql/default.nix
+++ b/pkgs/development/python-modules/datasette-template-sql/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , datasette
 , fetchFromGitHub
-, pytest-asyncio
 , pythonOlder
 }:
 
diff --git a/pkgs/development/python-modules/datatable/default.nix b/pkgs/development/python-modules/datatable/default.nix
index 599d2e6cec72..08f31efdd8eb 100644
--- a/pkgs/development/python-modules/datatable/default.nix
+++ b/pkgs/development/python-modules/datatable/default.nix
@@ -3,7 +3,6 @@
 , buildPythonPackage
 , fetchFromGitHub
 , pipInstallHook
-, writeText
 , blessed
 , docutils
 , libcxx
diff --git a/pkgs/development/python-modules/dateparser/default.nix b/pkgs/development/python-modules/dateparser/default.nix
index 3f6bfdf86d6a..4b7fb0c1175e 100644
--- a/pkgs/development/python-modules/dateparser/default.nix
+++ b/pkgs/development/python-modules/dateparser/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , pythonOlder
 , fetchFromGitHub
-, fetchpatch
 , python-dateutil
 , pytz
 , regex
diff --git a/pkgs/development/python-modules/deepmerge/default.nix b/pkgs/development/python-modules/deepmerge/default.nix
index 2ef1e6aa5182..8d675f5715fb 100644
--- a/pkgs/development/python-modules/deepmerge/default.nix
+++ b/pkgs/development/python-modules/deepmerge/default.nix
@@ -3,7 +3,6 @@
 , fetchPypi
 , isPy27
 , setuptools-scm
-, vcver
 , pytestCheckHook
 }:
 
diff --git a/pkgs/development/python-modules/deltachat/default.nix b/pkgs/development/python-modules/deltachat/default.nix
index 034be82d7e39..7222266132ca 100644
--- a/pkgs/development/python-modules/deltachat/default.nix
+++ b/pkgs/development/python-modules/deltachat/default.nix
@@ -1,5 +1,4 @@
-{ lib
-, buildPythonPackage
+{ buildPythonPackage
 , pythonOlder
 , pkg-config
 , pkgconfig
diff --git a/pkgs/development/python-modules/devolo-plc-api/default.nix b/pkgs/development/python-modules/devolo-plc-api/default.nix
index 643674f4f0a1..fb1553a22a66 100644
--- a/pkgs/development/python-modules/devolo-plc-api/default.nix
+++ b/pkgs/development/python-modules/devolo-plc-api/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, fetchpatch
 , httpx
 , protobuf
 , pytest-asyncio
diff --git a/pkgs/development/python-modules/django-anymail/default.nix b/pkgs/development/python-modules/django-anymail/default.nix
index fb8ca502695d..4e3fcdb64467 100644
--- a/pkgs/development/python-modules/django-anymail/default.nix
+++ b/pkgs/development/python-modules/django-anymail/default.nix
@@ -5,7 +5,6 @@
 , requests
 , django
 , boto3
-, python
 , mock
 , pytestCheckHook
 , pytest-django
diff --git a/pkgs/development/python-modules/django-appconf/default.nix b/pkgs/development/python-modules/django-appconf/default.nix
index 66eef9d47288..99cc58a751d4 100644
--- a/pkgs/development/python-modules/django-appconf/default.nix
+++ b/pkgs/development/python-modules/django-appconf/default.nix
@@ -3,7 +3,6 @@
 , fetchFromGitHub
 , pythonOlder
 , django
-, six
 , python
 }:
 
diff --git a/pkgs/development/python-modules/django-picklefield/default.nix b/pkgs/development/python-modules/django-picklefield/default.nix
index b1dab2e73c91..8b736cadf02b 100644
--- a/pkgs/development/python-modules/django-picklefield/default.nix
+++ b/pkgs/development/python-modules/django-picklefield/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchFromGitHub, django, pytest, pytest-django, python }:
+{ lib, buildPythonPackage, fetchFromGitHub, django, python }:
 
 buildPythonPackage rec {
   pname = "django-picklefield";
diff --git a/pkgs/development/python-modules/django/4.nix b/pkgs/development/python-modules/django/4.nix
index db702d0ed7a6..84163168ac9f 100644
--- a/pkgs/development/python-modules/django/4.nix
+++ b/pkgs/development/python-modules/django/4.nix
@@ -9,7 +9,6 @@
 , setuptools
 
 # patched in
-, fetchpatch
 , geos
 , gdal
 , withGdal ? false
diff --git a/pkgs/development/python-modules/django_silk/default.nix b/pkgs/development/python-modules/django_silk/default.nix
index 0b420e9362c9..81db28aec40d 100644
--- a/pkgs/development/python-modules/django_silk/default.nix
+++ b/pkgs/development/python-modules/django_silk/default.nix
@@ -4,7 +4,6 @@
 , django
 , factory_boy
 , fetchFromGitHub
-, fetchpatch
 , freezegun
 , gprof2dot
 , jinja2
diff --git a/pkgs/development/python-modules/dm-haiku/tests.nix b/pkgs/development/python-modules/dm-haiku/tests.nix
index a951323e5d89..153faa85ed33 100644
--- a/pkgs/development/python-modules/dm-haiku/tests.nix
+++ b/pkgs/development/python-modules/dm-haiku/tests.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, buildPythonPackage
+{ buildPythonPackage
 , dm-haiku
 , chex
 , cloudpickle
diff --git a/pkgs/development/python-modules/dm-sonnet/default.nix b/pkgs/development/python-modules/dm-sonnet/default.nix
index 0f1518d6e5a0..556bf092b272 100644
--- a/pkgs/development/python-modules/dm-sonnet/default.nix
+++ b/pkgs/development/python-modules/dm-sonnet/default.nix
@@ -1,5 +1,4 @@
 { lib
-, absl-py
 , buildPythonPackage
 , dm-tree
 , docutils
diff --git a/pkgs/development/python-modules/domeneshop/default.nix b/pkgs/development/python-modules/domeneshop/default.nix
index b266412219b4..ce715c0b272f 100644
--- a/pkgs/development/python-modules/domeneshop/default.nix
+++ b/pkgs/development/python-modules/domeneshop/default.nix
@@ -3,9 +3,6 @@
 , fetchPypi
 , pythonOlder
 , urllib3
-, pyopenssl
-, cryptography
-, idna
 , certifi
 }:
 
diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
index 6547e0d2942c..4c4058abc8a0 100644
--- a/pkgs/development/python-modules/duckdb/default.nix
+++ b/pkgs/development/python-modules/duckdb/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, fetchpatch
 , duckdb
 , google-cloud-storage
 , mypy
diff --git a/pkgs/development/python-modules/dugong/default.nix b/pkgs/development/python-modules/dugong/default.nix
index 6c87d50ccfd4..2ab121990654 100644
--- a/pkgs/development/python-modules/dugong/default.nix
+++ b/pkgs/development/python-modules/dugong/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchFromGitHub
 , pythonOlder
-, pythonAtLeast
 , pytestCheckHook
 }:
 
diff --git a/pkgs/development/python-modules/durus/default.nix b/pkgs/development/python-modules/durus/default.nix
index 456ae010d63c..dc102377e2bd 100644
--- a/pkgs/development/python-modules/durus/default.nix
+++ b/pkgs/development/python-modules/durus/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, buildPythonPackage, fetchPypi }:
+{ lib, buildPythonPackage, fetchPypi }:
 
 buildPythonPackage rec {
   pname = "Durus";
diff --git a/pkgs/development/python-modules/dvc-http/default.nix b/pkgs/development/python-modules/dvc-http/default.nix
index cb812d850c16..f549fb7b2da1 100644
--- a/pkgs/development/python-modules/dvc-http/default.nix
+++ b/pkgs/development/python-modules/dvc-http/default.nix
@@ -5,7 +5,6 @@
 , dvc-objects
 , fsspec
 , pythonOlder
-, pythonRelaxDepsHook
 , setuptools-scm
 }:
 
diff --git a/pkgs/development/python-modules/dvclive/default.nix b/pkgs/development/python-modules/dvclive/default.nix
index 954d2e4902bb..106ec15ca055 100644
--- a/pkgs/development/python-modules/dvclive/default.nix
+++ b/pkgs/development/python-modules/dvclive/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , dvc-render
 , fetchFromGitHub
-, pytestCheckHook
 , pythonOlder
 , ruamel-yaml
 , setuptools
diff --git a/pkgs/development/python-modules/easy-thumbnails/default.nix b/pkgs/development/python-modules/easy-thumbnails/default.nix
index 97afb19058f1..0850d482ff0d 100644
--- a/pkgs/development/python-modules/easy-thumbnails/default.nix
+++ b/pkgs/development/python-modules/easy-thumbnails/default.nix
@@ -3,7 +3,6 @@
 , django
 , fetchPypi
 , pillow
-, pytestCheckHook
 , pythonOlder
 , reportlab
 , svglib
diff --git a/pkgs/development/python-modules/ecs-logging/default.nix b/pkgs/development/python-modules/ecs-logging/default.nix
index 85c574eb3da2..012f1791d972 100644
--- a/pkgs/development/python-modules/ecs-logging/default.nix
+++ b/pkgs/development/python-modules/ecs-logging/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchFromGitHub
 , flit-core
-, pytestCheckHook
 , pythonOlder
 }:
 
diff --git a/pkgs/development/python-modules/edlib/default.nix b/pkgs/development/python-modules/edlib/default.nix
index 30c3f8fb3b42..92cb4d742f67 100644
--- a/pkgs/development/python-modules/edlib/default.nix
+++ b/pkgs/development/python-modules/edlib/default.nix
@@ -1,7 +1,5 @@
-{ lib
-, buildPythonPackage
+{ buildPythonPackage
 , pythonOlder
-, fetchFromGitHub
 , edlib
 , cython
 , python
diff --git a/pkgs/development/python-modules/elkm1-lib/default.nix b/pkgs/development/python-modules/elkm1-lib/default.nix
index a418e3006dbd..0cc673200957 100644
--- a/pkgs/development/python-modules/elkm1-lib/default.nix
+++ b/pkgs/development/python-modules/elkm1-lib/default.nix
@@ -2,7 +2,6 @@
 , async-timeout
 , buildPythonPackage
 , fetchFromGitHub
-, fetchpatch
 , poetry-core
 , pyserial-asyncio
 , pytest-asyncio
diff --git a/pkgs/development/python-modules/emailthreads/default.nix b/pkgs/development/python-modules/emailthreads/default.nix
index 0f13e877e596..46cb5436482d 100644
--- a/pkgs/development/python-modules/emailthreads/default.nix
+++ b/pkgs/development/python-modules/emailthreads/default.nix
@@ -1,5 +1,5 @@
 { lib, fetchFromGitHub, buildPythonPackage
-, python, isPy3k, unittestCheckHook }:
+, isPy3k, unittestCheckHook }:
 
 buildPythonPackage rec {
   pname = "emailthreads";
diff --git a/pkgs/development/python-modules/entrypoints/default.nix b/pkgs/development/python-modules/entrypoints/default.nix
index fe83e797d97a..b4bdec3bb57c 100644
--- a/pkgs/development/python-modules/entrypoints/default.nix
+++ b/pkgs/development/python-modules/entrypoints/default.nix
@@ -3,7 +3,6 @@
 , pythonOlder
 , fetchPypi
 , flit-core
-, configparser
 , pytestCheckHook
 }:
 
diff --git a/pkgs/development/python-modules/envoy-reader/default.nix b/pkgs/development/python-modules/envoy-reader/default.nix
index 15603b59d23d..1f633d6b4e0c 100644
--- a/pkgs/development/python-modules/envoy-reader/default.nix
+++ b/pkgs/development/python-modules/envoy-reader/default.nix
@@ -3,7 +3,6 @@
 , buildPythonPackage
 , envoy-utils
 , fetchFromGitHub
-, fetchpatch
 , httpx
 , pyjwt
 , pytest-asyncio
diff --git a/pkgs/development/python-modules/evaluate/default.nix b/pkgs/development/python-modules/evaluate/default.nix
index 6412e7834a62..a0affce355f1 100644
--- a/pkgs/development/python-modules/evaluate/default.nix
+++ b/pkgs/development/python-modules/evaluate/default.nix
@@ -3,7 +3,6 @@
 , fetchFromGitHub
 , pythonOlder
 , pythonRelaxDepsHook
-, pytestCheckHook
 , cookiecutter
 , datasets
 , dill
diff --git a/pkgs/development/python-modules/ezyrb/default.nix b/pkgs/development/python-modules/ezyrb/default.nix
index 5a1bb19734ff..646e83c42f26 100644
--- a/pkgs/development/python-modules/ezyrb/default.nix
+++ b/pkgs/development/python-modules/ezyrb/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , buildPythonPackage
 , fetchFromGitHub
 , pythonOlder
diff --git a/pkgs/development/python-modules/farama-notifications/default.nix b/pkgs/development/python-modules/farama-notifications/default.nix
index eb449b53c1c9..c6d08af0a33d 100644
--- a/pkgs/development/python-modules/farama-notifications/default.nix
+++ b/pkgs/development/python-modules/farama-notifications/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, numpy
 , setuptools
 }:
 
diff --git a/pkgs/development/python-modules/fastai/default.nix b/pkgs/development/python-modules/fastai/default.nix
index 9f58d0434329..cd1d3a652cdb 100644
--- a/pkgs/development/python-modules/fastai/default.nix
+++ b/pkgs/development/python-modules/fastai/default.nix
@@ -4,7 +4,6 @@
 , fastprogress
 , fastcore
 , fastdownload
-, torch
 , torchvision
 , matplotlib
 , pillow
diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
index fec7d7b6a6dd..0410c8873cfa 100644
--- a/pkgs/development/python-modules/fastapi/default.nix
+++ b/pkgs/development/python-modules/fastapi/default.nix
@@ -6,7 +6,6 @@
 , pytestCheckHook
 , pytest-asyncio
 , aiosqlite
-, databases
 , flask
 , httpx
 , hatchling
diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
index 544bb26936d6..ab0737492ab1 100644
--- a/pkgs/development/python-modules/fastcore/default.nix
+++ b/pkgs/development/python-modules/fastcore/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchFromGitHub
 , packaging
-, pytestCheckHook
 , pythonOlder
 }:
 
diff --git a/pkgs/development/python-modules/fastnumbers/default.nix b/pkgs/development/python-modules/fastnumbers/default.nix
index e3a91b366d3f..158ea2c457de 100644
--- a/pkgs/development/python-modules/fastnumbers/default.nix
+++ b/pkgs/development/python-modules/fastnumbers/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , buildPythonPackage
-, fastnumbers
 , fetchFromGitHub
 , hypothesis
 , numpy
diff --git a/pkgs/development/python-modules/faust-cchardet/default.nix b/pkgs/development/python-modules/faust-cchardet/default.nix
index ad979dbaf6ab..df152bc4c057 100644
--- a/pkgs/development/python-modules/faust-cchardet/default.nix
+++ b/pkgs/development/python-modules/faust-cchardet/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , buildPythonPackage
 , fetchFromGitHub
 , cython
diff --git a/pkgs/development/python-modules/fenics/default.nix b/pkgs/development/python-modules/fenics/default.nix
index 277d28997e6e..e1e2194173d0 100644
--- a/pkgs/development/python-modules/fenics/default.nix
+++ b/pkgs/development/python-modules/fenics/default.nix
@@ -6,7 +6,6 @@
 , cmake
 , doxygen
 , eigen
-, gtest
 , hdf5
 , lapack
 , mpi
diff --git a/pkgs/development/python-modules/fiblary3-fork/default.nix b/pkgs/development/python-modules/fiblary3-fork/default.nix
index eeab77847c91..c35711f06d71 100644
--- a/pkgs/development/python-modules/fiblary3-fork/default.nix
+++ b/pkgs/development/python-modules/fiblary3-fork/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, isPy3k
 , fetchPypi
 , fixtures
 , jsonpatch
@@ -11,7 +10,6 @@
 , requests
 , requests-mock
 , six
-, sphinx
 , testtools
 }:
 
diff --git a/pkgs/development/python-modules/flask-admin/default.nix b/pkgs/development/python-modules/flask-admin/default.nix
index b524a941f414..65698ab108da 100644
--- a/pkgs/development/python-modules/flask-admin/default.nix
+++ b/pkgs/development/python-modules/flask-admin/default.nix
@@ -5,7 +5,6 @@
 , buildPythonPackage
 , colour
 , email-validator
-, enum34
 , fetchPypi
 , flask
 , flask-babelex
diff --git a/pkgs/development/python-modules/flask-wtf/default.nix b/pkgs/development/python-modules/flask-wtf/default.nix
index 4954f19f91de..abd8d25c1d96 100644
--- a/pkgs/development/python-modules/flask-wtf/default.nix
+++ b/pkgs/development/python-modules/flask-wtf/default.nix
@@ -1,6 +1,5 @@
 { lib
 , fetchPypi
-, fetchpatch
 , buildPythonPackage
 , flask
 , itsdangerous
diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
index 85660368f6ee..35b93cc8454e 100644
--- a/pkgs/development/python-modules/flax/default.nix
+++ b/pkgs/development/python-modules/flax/default.nix
@@ -11,7 +11,6 @@
 , pytest-xdist
 , pytestCheckHook
 , tensorflow
-, fetchpatch
 , rich
 }:
 
diff --git a/pkgs/development/python-modules/foolscap/default.nix b/pkgs/development/python-modules/foolscap/default.nix
index 2da82762195b..12be2fe0fa47 100644
--- a/pkgs/development/python-modules/foolscap/default.nix
+++ b/pkgs/development/python-modules/foolscap/default.nix
@@ -5,7 +5,6 @@
 , pyopenssl
 , pytestCheckHook
 , pythonOlder
-, service-identity
 , six
 , twisted
 , txi2p-tahoe
diff --git a/pkgs/development/python-modules/formulaic/default.nix b/pkgs/development/python-modules/formulaic/default.nix
index 3cfe44c55d53..50ee8cc0ac52 100644
--- a/pkgs/development/python-modules/formulaic/default.nix
+++ b/pkgs/development/python-modules/formulaic/default.nix
@@ -4,7 +4,6 @@
 , pytestCheckHook
 , hatchling
 , hatch-vcs
-, git
 , astor
 , interface-meta
 , numpy
diff --git a/pkgs/development/python-modules/fpylll/default.nix b/pkgs/development/python-modules/fpylll/default.nix
index 230f83a8e4b2..c5c3cf376c29 100644
--- a/pkgs/development/python-modules/fpylll/default.nix
+++ b/pkgs/development/python-modules/fpylll/default.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, lib
+{ lib
 , fetchFromGitHub
 , buildPythonPackage
 , pkgconfig
diff --git a/pkgs/development/python-modules/ftputil/default.nix b/pkgs/development/python-modules/ftputil/default.nix
index 186cb45c941c..bc02ba66b7cb 100644
--- a/pkgs/development/python-modules/ftputil/default.nix
+++ b/pkgs/development/python-modules/ftputil/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , buildPythonPackage
 , fetchPypi
 , freezegun
diff --git a/pkgs/development/python-modules/funcparserlib/default.nix b/pkgs/development/python-modules/funcparserlib/default.nix
index fd2345fea0ed..59a4616f9afa 100644
--- a/pkgs/development/python-modules/funcparserlib/default.nix
+++ b/pkgs/development/python-modules/funcparserlib/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchFromGitHub
 , poetry-core
-, python
 , pytestCheckHook
 , pythonOlder
 , six
diff --git a/pkgs/development/python-modules/future-typing/default.nix b/pkgs/development/python-modules/future-typing/default.nix
index 61a87e02253d..37144e756eed 100644
--- a/pkgs/development/python-modules/future-typing/default.nix
+++ b/pkgs/development/python-modules/future-typing/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, pytestCheckHook
 , typing-extensions
 }:
 
diff --git a/pkgs/development/python-modules/gcs-oauth2-boto-plugin/default.nix b/pkgs/development/python-modules/gcs-oauth2-boto-plugin/default.nix
index cb298fa2bab1..6cd0a813d470 100644
--- a/pkgs/development/python-modules/gcs-oauth2-boto-plugin/default.nix
+++ b/pkgs/development/python-modules/gcs-oauth2-boto-plugin/default.nix
@@ -1,7 +1,6 @@
 { lib
 , boto
 , buildPythonPackage
-, fasteners
 , fetchFromGitHub
 , freezegun
 , google-reauth
@@ -10,7 +9,6 @@
 , pyopenssl
 , pytestCheckHook
 , pythonOlder
-, pythonRelaxDepsHook
 , retry_decorator
 , rsa
 , six
diff --git a/pkgs/development/python-modules/gensim/default.nix b/pkgs/development/python-modules/gensim/default.nix
index 183454dac89d..101ae56a6752 100644
--- a/pkgs/development/python-modules/gensim/default.nix
+++ b/pkgs/development/python-modules/gensim/default.nix
@@ -6,7 +6,6 @@
 , numpy
 , scipy
 , smart-open
-, testfixtures
 , pyemd
 , pytestCheckHook
 , pythonOlder
diff --git a/pkgs/development/python-modules/geojson/default.nix b/pkgs/development/python-modules/geojson/default.nix
index 69cd2ed30653..f6b56f11ac90 100644
--- a/pkgs/development/python-modules/geojson/default.nix
+++ b/pkgs/development/python-modules/geojson/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, glibcLocales
 , unittestCheckHook
  }:
 
diff --git a/pkgs/development/python-modules/gevent-socketio/default.nix b/pkgs/development/python-modules/gevent-socketio/default.nix
index 338398714494..6532053a0954 100644
--- a/pkgs/development/python-modules/gevent-socketio/default.nix
+++ b/pkgs/development/python-modules/gevent-socketio/default.nix
@@ -3,7 +3,6 @@
 , fetchPypi
 , gevent
 , gevent-websocket
-, mock
 , versiontools
 , pythonOlder
 }:
diff --git a/pkgs/development/python-modules/gevent/default.nix b/pkgs/development/python-modules/gevent/default.nix
index 690c0b73e6ea..2f42038f8697 100644
--- a/pkgs/development/python-modules/gevent/default.nix
+++ b/pkgs/development/python-modules/gevent/default.nix
@@ -2,7 +2,6 @@
 , fetchPypi
 , buildPythonPackage
 , isPyPy
-, python
 , libev
 , greenlet
 , setuptools
diff --git a/pkgs/development/python-modules/ghapi/default.nix b/pkgs/development/python-modules/ghapi/default.nix
index c613809b347d..ab40ef0464ac 100644
--- a/pkgs/development/python-modules/ghapi/default.nix
+++ b/pkgs/development/python-modules/ghapi/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pytestCheckHook
 , fastcore
 , packaging
 , pythonOlder
diff --git a/pkgs/development/python-modules/gitpython/default.nix b/pkgs/development/python-modules/gitpython/default.nix
index 0915170bc7f6..705fae08219a 100644
--- a/pkgs/development/python-modules/gitpython/default.nix
+++ b/pkgs/development/python-modules/gitpython/default.nix
@@ -5,7 +5,6 @@
 , gitdb
 , pkgs
 , pythonOlder
-, substituteAll
 , typing-extensions
 }:
 
diff --git a/pkgs/development/python-modules/google-auth-oauthlib/default.nix b/pkgs/development/python-modules/google-auth-oauthlib/default.nix
index 134fb80d41a9..b5ab7f3ee176 100644
--- a/pkgs/development/python-modules/google-auth-oauthlib/default.nix
+++ b/pkgs/development/python-modules/google-auth-oauthlib/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , buildPythonPackage
 , fetchPypi
 , click
diff --git a/pkgs/development/python-modules/gpustat/default.nix b/pkgs/development/python-modules/gpustat/default.nix
index 1acb6cf0061a..d63a8040ceb4 100644
--- a/pkgs/development/python-modules/gpustat/default.nix
+++ b/pkgs/development/python-modules/gpustat/default.nix
@@ -5,7 +5,6 @@
 , mockito
 , nvidia-ml-py
 , psutil
-, pytest-runner
 , pythonRelaxDepsHook
 , pytestCheckHook
 }:
diff --git a/pkgs/development/python-modules/graphene/default.nix b/pkgs/development/python-modules/graphene/default.nix
index 190d3e708205..67a374672652 100644
--- a/pkgs/development/python-modules/graphene/default.nix
+++ b/pkgs/development/python-modules/graphene/default.nix
@@ -10,7 +10,6 @@
 , pytest-benchmark
 , pytest-mock
 , pytestCheckHook
-, pythonAtLeast
 , pythonOlder
 , pytz
 , snapshottest
diff --git a/pkgs/development/python-modules/graphite-web/default.nix b/pkgs/development/python-modules/graphite-web/default.nix
index f20e251fadd8..be13c779c943 100644
--- a/pkgs/development/python-modules/graphite-web/default.nix
+++ b/pkgs/development/python-modules/graphite-web/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , buildPythonPackage
 , python
 , cairocffi
diff --git a/pkgs/development/python-modules/green/default.nix b/pkgs/development/python-modules/green/default.nix
index 56f6bfae2a42..d18fc5b9e286 100644
--- a/pkgs/development/python-modules/green/default.nix
+++ b/pkgs/development/python-modules/green/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , pythonOlder
 , fetchPypi
-, django
 , colorama
 , coverage
 , unidecode
diff --git a/pkgs/development/python-modules/greenlet/default.nix b/pkgs/development/python-modules/greenlet/default.nix
index 3c5049a8a619..aa3831edda90 100644
--- a/pkgs/development/python-modules/greenlet/default.nix
+++ b/pkgs/development/python-modules/greenlet/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, isPyPy
 , objgraph
 , psutil
 , pytestCheckHook
diff --git a/pkgs/development/python-modules/gruut/default.nix b/pkgs/development/python-modules/gruut/default.nix
index bd6e95909d99..f6db729e6117 100644
--- a/pkgs/development/python-modules/gruut/default.nix
+++ b/pkgs/development/python-modules/gruut/default.nix
@@ -8,7 +8,6 @@
 , jsonlines
 , num2words
 , python-crfsuite
-, python
 , networkx
 , glibcLocales
 , pytestCheckHook
diff --git a/pkgs/development/python-modules/h5netcdf/default.nix b/pkgs/development/python-modules/h5netcdf/default.nix
index 55fb49b1ccb5..85934cb383ad 100644
--- a/pkgs/development/python-modules/h5netcdf/default.nix
+++ b/pkgs/development/python-modules/h5netcdf/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, fetchpatch
 , h5py
 , pytestCheckHook
 , netcdf4
diff --git a/pkgs/development/python-modules/habanero/default.nix b/pkgs/development/python-modules/habanero/default.nix
index 8450386c2677..4f7c19c4fd11 100644
--- a/pkgs/development/python-modules/habanero/default.nix
+++ b/pkgs/development/python-modules/habanero/default.nix
@@ -4,7 +4,6 @@
 , setuptools-scm
 , requests
 , tqdm
-, nose
 , vcrpy
 , pytestCheckHook
 , pythonOlder
diff --git a/pkgs/development/python-modules/hahomematic/default.nix b/pkgs/development/python-modules/hahomematic/default.nix
index 88fdc5465c54..6986429eca4d 100644
--- a/pkgs/development/python-modules/hahomematic/default.nix
+++ b/pkgs/development/python-modules/hahomematic/default.nix
@@ -10,7 +10,6 @@
 , pythonOlder
 , setuptools
 , voluptuous
-, websocket-client
 , xmltodict
 }:
 
diff --git a/pkgs/development/python-modules/heatzypy/default.nix b/pkgs/development/python-modules/heatzypy/default.nix
index 7cb1daa10cf2..cd836bbda6f8 100644
--- a/pkgs/development/python-modules/heatzypy/default.nix
+++ b/pkgs/development/python-modules/heatzypy/default.nix
@@ -3,7 +3,6 @@
 , buildPythonPackage
 , fetchFromGitHub
 , requests
-, pytestCheckHook
 , pythonOlder
 }:
 
diff --git a/pkgs/development/python-modules/holoviews/default.nix b/pkgs/development/python-modules/holoviews/default.nix
index b60343dfc68a..82fa2d503833 100644
--- a/pkgs/development/python-modules/holoviews/default.nix
+++ b/pkgs/development/python-modules/holoviews/default.nix
@@ -1,11 +1,7 @@
 { lib
-, bokeh
 , buildPythonPackage
 , colorcet
 , fetchPypi
-, ipython
-, matplotlib
-, notebook
 , numpy
 , pandas
 , panel
diff --git a/pkgs/development/python-modules/homeassistant-pyozw/default.nix b/pkgs/development/python-modules/homeassistant-pyozw/default.nix
index 271059e48518..e9eaac435bfc 100644
--- a/pkgs/development/python-modules/homeassistant-pyozw/default.nix
+++ b/pkgs/development/python-modules/homeassistant-pyozw/default.nix
@@ -1,7 +1,7 @@
 { python_openzwave, fetchPypi, openzwave, fetchFromGitHub }:
 
 (python_openzwave.override {
-  openzwave = openzwave.overrideAttrs (oldAttrs: {
+  openzwave = openzwave.overrideAttrs (_oldAttrs: {
     version = "unstable-2020-03-24";
 
     src = fetchFromGitHub {
@@ -13,7 +13,7 @@
 
     patches = [ ];
   });
-}).overridePythonAttrs (oldAttrs: rec {
+}).overridePythonAttrs (_oldAttrs: rec {
   pname = "homeassistant_pyozw";
   version = "0.1.10";
 
diff --git a/pkgs/development/python-modules/httpretty/default.nix b/pkgs/development/python-modules/httpretty/default.nix
index aeab2d9e00a6..1debe7b5e148 100644
--- a/pkgs/development/python-modules/httpretty/default.nix
+++ b/pkgs/development/python-modules/httpretty/default.nix
@@ -3,7 +3,6 @@
 , fetchPypi
 , sure
 , six
-, pytest
 , freezegun
 , pytestCheckHook
 }:
diff --git a/pkgs/development/python-modules/httpx-socks/default.nix b/pkgs/development/python-modules/httpx-socks/default.nix
index 3ac4635ab71f..0315069aeed0 100644
--- a/pkgs/development/python-modules/httpx-socks/default.nix
+++ b/pkgs/development/python-modules/httpx-socks/default.nix
@@ -1,7 +1,6 @@
 { lib
 , async-timeout
 , buildPythonPackage
-, curio
 , fetchFromGitHub
 , flask
 , httpcore
@@ -12,7 +11,6 @@
 , pytestCheckHook
 , python-socks
 , pythonOlder
-, sniffio
 , starlette
 , trio
 , yarl
diff --git a/pkgs/development/python-modules/hy/default.nix b/pkgs/development/python-modules/hy/default.nix
index aed8e99e0f84..dbd4fcb85a27 100644
--- a/pkgs/development/python-modules/hy/default.nix
+++ b/pkgs/development/python-modules/hy/default.nix
@@ -60,7 +60,7 @@ buildPythonPackage rec {
     #   hy.withPackages (ps: with ps; [ hyrule requests ])
     withPackages = python-packages:
       (python.withPackages
-        (ps: (python-packages ps) ++ [ ps.hy ])).overrideAttrs (old: {
+        (ps: (python-packages ps) ++ [ ps.hy ])).overrideAttrs (_old: {
           name = "${hy.name}-env";
           meta = lib.mergeAttrs (builtins.removeAttrs hy.meta [ "license" ]) {
             mainProgram = "hy";
diff --git a/pkgs/development/python-modules/hyperion-py/default.nix b/pkgs/development/python-modules/hyperion-py/default.nix
index 1e0f08936fb4..c1135abb2976 100644
--- a/pkgs/development/python-modules/hyperion-py/default.nix
+++ b/pkgs/development/python-modules/hyperion-py/default.nix
@@ -5,7 +5,6 @@
 , fetchpatch
 , pytestCheckHook
 , pythonOlder
-, pythonAtLeast
 , poetry-core
 , pytest-aiohttp
 , pytest-asyncio
diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
index d1196d4bc3b4..1c6e06005b9e 100644
--- a/pkgs/development/python-modules/ibis-framework/default.nix
+++ b/pkgs/development/python-modules/ibis-framework/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, fetchpatch
 , pythonOlder
 , pytestCheckHook
 , atpublic
@@ -35,7 +34,6 @@
 , pytest-randomly
 , pytest-snapshot
 , pytest-xdist
-, python
 , pytz
 , regex
 , rich
diff --git a/pkgs/development/python-modules/ihatemoney/default.nix b/pkgs/development/python-modules/ihatemoney/default.nix
index c2aaac654859..081b32883b0c 100644
--- a/pkgs/development/python-modules/ihatemoney/default.nix
+++ b/pkgs/development/python-modules/ihatemoney/default.nix
@@ -3,7 +3,6 @@
 , pythonOlder
 , nixosTests
 , fetchPypi
-, alembic
 , aniso8601
 , babel
 , blinker
@@ -29,9 +28,7 @@
 , pytz
 , requests
 , sqlalchemy
-, sqlalchemy-utils
 , sqlalchemy-continuum
-, sqlalchemy-i18n
 , werkzeug
 , wtforms
 , psycopg2 # optional, for postgresql support
diff --git a/pkgs/development/python-modules/influxdb/default.nix b/pkgs/development/python-modules/influxdb/default.nix
index a44a2e300429..bac53129cf24 100644
--- a/pkgs/development/python-modules/influxdb/default.nix
+++ b/pkgs/development/python-modules/influxdb/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , python-dateutil
 , fetchPypi
-, fetchpatch
 , mock
 , msgpack
 , nose
diff --git a/pkgs/development/python-modules/iniconfig/default.nix b/pkgs/development/python-modules/iniconfig/default.nix
index 04f06c013d4b..7cdfa582c84e 100644
--- a/pkgs/development/python-modules/iniconfig/default.nix
+++ b/pkgs/development/python-modules/iniconfig/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , substituteAll
 , fetchPypi
-, hatch-vcs
 , hatchling
 }:
 
diff --git a/pkgs/development/python-modules/installer/default.nix b/pkgs/development/python-modules/installer/default.nix
index 9d3c8185322a..9d364cb2b0e7 100644
--- a/pkgs/development/python-modules/installer/default.nix
+++ b/pkgs/development/python-modules/installer/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchFromGitHub
 , pytestCheckHook
 , flit-core
diff --git a/pkgs/development/python-modules/intake/default.nix b/pkgs/development/python-modules/intake/default.nix
index 687fe8e58e6b..ecefab490910 100644
--- a/pkgs/development/python-modules/intake/default.nix
+++ b/pkgs/development/python-modules/intake/default.nix
@@ -11,7 +11,6 @@
 , jinja2
 , msgpack
 , msgpack-numpy
-, numpy
 , pandas
 , panel
 , pyarrow
diff --git a/pkgs/development/python-modules/ipython/default.nix b/pkgs/development/python-modules/ipython/default.nix
index d0fd08146bcf..b113c4ff258a 100644
--- a/pkgs/development/python-modules/ipython/default.nix
+++ b/pkgs/development/python-modules/ipython/default.nix
@@ -2,7 +2,6 @@
 , stdenv
 , buildPythonPackage
 , fetchPypi
-, fetchpatch
 , pythonOlder
 
 # Build dependencies
diff --git a/pkgs/development/python-modules/jaraco-abode/default.nix b/pkgs/development/python-modules/jaraco-abode/default.nix
index 9f6f4aa3ca73..fa2f8b645a11 100644
--- a/pkgs/development/python-modules/jaraco-abode/default.nix
+++ b/pkgs/development/python-modules/jaraco-abode/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , pythonOlder
 , fetchFromGitHub
-, fetchPypi
 , setuptools
 , setuptools-scm
 , requests
diff --git a/pkgs/development/python-modules/jaraco-email/default.nix b/pkgs/development/python-modules/jaraco-email/default.nix
index b99eff746f47..b2df59585197 100644
--- a/pkgs/development/python-modules/jaraco-email/default.nix
+++ b/pkgs/development/python-modules/jaraco-email/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , buildPythonPackage
 , pythonOlder
 , fetchFromGitHub
diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
index 8574ed207754..938c7fe917e8 100644
--- a/pkgs/development/python-modules/jaxlib/bin.nix
+++ b/pkgs/development/python-modules/jaxlib/bin.nix
@@ -18,10 +18,8 @@
 , autoPatchelfHook
 , buildPythonPackage
 , config
-, cudnn ? cudaPackages.cudnn
 , fetchurl
 , flatbuffers
-, isPy39
 , lib
 , python
 , scipy
diff --git a/pkgs/development/python-modules/joblib/default.nix b/pkgs/development/python-modules/joblib/default.nix
index 2a2389cf8277..c4f7c81e13b5 100644
--- a/pkgs/development/python-modules/joblib/default.nix
+++ b/pkgs/development/python-modules/joblib/default.nix
@@ -1,5 +1,4 @@
 { lib
-, pythonAtLeast
 , pythonOlder
 , buildPythonPackage
 , fetchPypi
diff --git a/pkgs/development/python-modules/jpylyzer/default.nix b/pkgs/development/python-modules/jpylyzer/default.nix
index 81f3c11b1b1c..bd6d17b880d9 100644
--- a/pkgs/development/python-modules/jpylyzer/default.nix
+++ b/pkgs/development/python-modules/jpylyzer/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , fetchFromGitHub
 , buildPythonPackage
 , six
diff --git a/pkgs/development/python-modules/junos-eznc/default.nix b/pkgs/development/python-modules/junos-eznc/default.nix
index d50dd571764b..4da4edeabb7a 100644
--- a/pkgs/development/python-modules/junos-eznc/default.nix
+++ b/pkgs/development/python-modules/junos-eznc/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, fetchpatch
 , jinja2
 , lxml
 , mock
diff --git a/pkgs/development/python-modules/jupyter-lsp/default.nix b/pkgs/development/python-modules/jupyter-lsp/default.nix
index ca01f39dae10..5919e71cb6c0 100644
--- a/pkgs/development/python-modules/jupyter-lsp/default.nix
+++ b/pkgs/development/python-modules/jupyter-lsp/default.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, lib
+{ lib
 , buildPythonPackage
 , fetchPypi
 , jupyter-server
diff --git a/pkgs/development/python-modules/jupyter_console/default.nix b/pkgs/development/python-modules/jupyter_console/default.nix
index 91e21f91019e..f4d8695b5d5b 100644
--- a/pkgs/development/python-modules/jupyter_console/default.nix
+++ b/pkgs/development/python-modules/jupyter_console/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , pythonOlder
-, substituteAll
 , hatchling
 , ipykernel
 , ipython
diff --git a/pkgs/development/python-modules/kaldi-active-grammar/fork.nix b/pkgs/development/python-modules/kaldi-active-grammar/fork.nix
index 7748e34df6f2..bfb566ed43be 100644
--- a/pkgs/development/python-modules/kaldi-active-grammar/fork.nix
+++ b/pkgs/development/python-modules/kaldi-active-grammar/fork.nix
@@ -13,7 +13,7 @@
 }:
 
 let
-  old-openfst = openfst.overrideAttrs (prev: {
+  old-openfst = openfst.overrideAttrs (_prev: {
     version = "kag-unstable-2022-05-06";
 
     src = fetchFromGitHub {
diff --git a/pkgs/development/python-modules/kanidm/default.nix b/pkgs/development/python-modules/kanidm/default.nix
index eb60f61d5f3c..ead6107a58e6 100644
--- a/pkgs/development/python-modules/kanidm/default.nix
+++ b/pkgs/development/python-modules/kanidm/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, fetchpatch
 , pythonOlder
 
 # build
diff --git a/pkgs/development/python-modules/keyring/default.nix b/pkgs/development/python-modules/keyring/default.nix
index 3e3cf64ce1cf..59fb7d4101bc 100644
--- a/pkgs/development/python-modules/keyring/default.nix
+++ b/pkgs/development/python-modules/keyring/default.nix
@@ -5,7 +5,6 @@
 , pythonOlder
 , setuptools-scm
 , importlib-metadata
-, dbus-python
 , jaraco_classes
 , jeepney
 , secretstorage
diff --git a/pkgs/development/python-modules/keyrings-alt/default.nix b/pkgs/development/python-modules/keyrings-alt/default.nix
index ab6959389a9e..8a81cac36a39 100644
--- a/pkgs/development/python-modules/keyrings-alt/default.nix
+++ b/pkgs/development/python-modules/keyrings-alt/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, pythonOlder
 , isPy27
 , six
 
diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
index d3276c622b86..b76573721c78 100644
--- a/pkgs/development/python-modules/kivy/default.nix
+++ b/pkgs/development/python-modules/kivy/default.nix
@@ -1,6 +1,5 @@
 { lib, stdenv
-, buildPythonPackage, fetchFromGitHub, fetchpatch
-, pkg-config, cython, docutils
+, buildPythonPackage, fetchFromGitHub, pkg-config, cython, docutils
 , kivy-garden
 , mesa, mtdev, SDL2, SDL2_image, SDL2_ttf, SDL2_mixer
 , ApplicationServices, AVFoundation, libcxx
diff --git a/pkgs/development/python-modules/klein/default.nix b/pkgs/development/python-modules/klein/default.nix
index 641388fbdd57..f4541cb73580 100644
--- a/pkgs/development/python-modules/klein/default.nix
+++ b/pkgs/development/python-modules/klein/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , attrs
 , buildPythonPackage
 , fetchFromGitHub
diff --git a/pkgs/development/python-modules/labelbox/default.nix b/pkgs/development/python-modules/labelbox/default.nix
index f5c9bdfed9e2..befc3d0e16c8 100644
--- a/pkgs/development/python-modules/labelbox/default.nix
+++ b/pkgs/development/python-modules/labelbox/default.nix
@@ -20,7 +20,6 @@
 , pytestCheckHook
 , pythonOlder
 , pythonRelaxDepsHook
-, rasterio
 , requests
 , shapely
 , tqdm
diff --git a/pkgs/development/python-modules/lark/default.nix b/pkgs/development/python-modules/lark/default.nix
index b5ba6c7583f1..00869b86289e 100644
--- a/pkgs/development/python-modules/lark/default.nix
+++ b/pkgs/development/python-modules/lark/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, python
 , regex
 , pytestCheckHook
 , js2py
diff --git a/pkgs/development/python-modules/larynx-train/default.nix b/pkgs/development/python-modules/larynx-train/default.nix
index 6e31d660cca9..06cf7d8a1b04 100644
--- a/pkgs/development/python-modules/larynx-train/default.nix
+++ b/pkgs/development/python-modules/larynx-train/default.nix
@@ -1,5 +1,4 @@
-{ lib
-, buildPythonPackage
+{ buildPythonPackage
 , larynx
 
 # build
diff --git a/pkgs/development/python-modules/laszip/default.nix b/pkgs/development/python-modules/laszip/default.nix
index cefd2d5f6e1a..5da54cad8dd5 100644
--- a/pkgs/development/python-modules/laszip/default.nix
+++ b/pkgs/development/python-modules/laszip/default.nix
@@ -2,10 +2,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , scikit-build-core
-, distlib
 , pytestCheckHook
-, pyproject-metadata
-, pathspec
 , pybind11
 , cmake
 , LASzip
diff --git a/pkgs/development/python-modules/ldaptor/default.nix b/pkgs/development/python-modules/ldaptor/default.nix
index edbcc2c11084..7abe985d6924 100644
--- a/pkgs/development/python-modules/ldaptor/default.nix
+++ b/pkgs/development/python-modules/ldaptor/default.nix
@@ -4,7 +4,6 @@
 , twisted
 , passlib
 , pyparsing
-, service-identity
 , six
 , zope_interface
 , pythonOlder
diff --git a/pkgs/development/python-modules/lektor/default.nix b/pkgs/development/python-modules/lektor/default.nix
index 1a3ad1b7f268..0ce562424b45 100644
--- a/pkgs/development/python-modules/lektor/default.nix
+++ b/pkgs/development/python-modules/lektor/default.nix
@@ -18,7 +18,6 @@
 , pyopenssl
 , pytest-click
 , pytest-mock
-, pytest-pylint
 , pytestCheckHook
 , python
 , pythonOlder
diff --git a/pkgs/development/python-modules/life360/default.nix b/pkgs/development/python-modules/life360/default.nix
index cb61561eacd5..15d7555e823c 100644
--- a/pkgs/development/python-modules/life360/default.nix
+++ b/pkgs/development/python-modules/life360/default.nix
@@ -2,7 +2,6 @@
 , aiohttp
 , buildPythonPackage
 , fetchFromGitHub
-, pytestCheckHook
 , pythonOlder
 }:
 
diff --git a/pkgs/development/python-modules/loguru/default.nix b/pkgs/development/python-modules/loguru/default.nix
index f89741e527af..d51178eaeeb3 100644
--- a/pkgs/development/python-modules/loguru/default.nix
+++ b/pkgs/development/python-modules/loguru/default.nix
@@ -3,7 +3,6 @@
 , aiocontextvars
 , buildPythonPackage
 , colorama
-, fetchpatch
 , fetchFromGitHub
 , freezegun
 , mypy
diff --git a/pkgs/development/python-modules/luxtronik/default.nix b/pkgs/development/python-modules/luxtronik/default.nix
index 14e0cece25c4..7cb24009feda 100644
--- a/pkgs/development/python-modules/luxtronik/default.nix
+++ b/pkgs/development/python-modules/luxtronik/default.nix
@@ -1,8 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pytestCheckHook
-, poetry-core
 , pythonOlder
 }:
 
diff --git a/pkgs/development/python-modules/m2crypto/default.nix b/pkgs/development/python-modules/m2crypto/default.nix
index 350f081db8ba..f5669ce76041 100644
--- a/pkgs/development/python-modules/m2crypto/default.nix
+++ b/pkgs/development/python-modules/m2crypto/default.nix
@@ -4,7 +4,6 @@
 , fetchpatch
 , swig2
 , openssl
-, typing
 , parameterized
 }:
 
diff --git a/pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix b/pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix
index 0a9e26771c4a..08a516eeb807 100644
--- a/pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix
+++ b/pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix
@@ -5,8 +5,6 @@
 , six
 , attrs
 , twisted
-, pyopenssl
-, service-identity
 , autobahn
 , treq
 , mock
diff --git a/pkgs/development/python-modules/mahotas/default.nix b/pkgs/development/python-modules/mahotas/default.nix
index fa711c1b4cc6..21a5f2d66fc0 100644
--- a/pkgs/development/python-modules/mahotas/default.nix
+++ b/pkgs/development/python-modules/mahotas/default.nix
@@ -1,6 +1,5 @@
 { buildPythonPackage
 , fetchFromGitHub
-, fetchpatch
 , pillow
 , scipy
 , numpy
diff --git a/pkgs/development/python-modules/manhole/default.nix b/pkgs/development/python-modules/manhole/default.nix
index 1480a002d0e2..750c3c0ecf9e 100644
--- a/pkgs/development/python-modules/manhole/default.nix
+++ b/pkgs/development/python-modules/manhole/default.nix
@@ -1,5 +1,4 @@
-{ lib, stdenv
-, buildPythonPackage
+{ lib, buildPythonPackage
 , fetchPypi
 , pytest
 , requests
diff --git a/pkgs/development/python-modules/mapbox-earcut/default.nix b/pkgs/development/python-modules/mapbox-earcut/default.nix
index fa4659ae40bd..a78887067f8f 100644
--- a/pkgs/development/python-modules/mapbox-earcut/default.nix
+++ b/pkgs/development/python-modules/mapbox-earcut/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, fetchPypi
 , fetchFromGitHub
 , numpy
 , pybind11
diff --git a/pkgs/development/python-modules/mat2/default.nix b/pkgs/development/python-modules/mat2/default.nix
index 3737bea08243..9361632f0db0 100644
--- a/pkgs/development/python-modules/mat2/default.nix
+++ b/pkgs/development/python-modules/mat2/default.nix
@@ -8,7 +8,6 @@
 , bubblewrap
 , exiftool
 , ffmpeg
-, mailcap
 , wrapGAppsHook
 , gdk-pixbuf
 , gobject-introspection
diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index b029b4cd2654..eea72009366e 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -9,14 +9,11 @@
 # build-system
 , pkg-config
 , pybind11
-, setuptools
 , setuptools-scm
 
 # native libraries
 , ffmpeg-headless
-, fontconfig
 , freetype
-, imagemagick
 , qhull
 
 # propagates
diff --git a/pkgs/development/python-modules/matrix-common/default.nix b/pkgs/development/python-modules/matrix-common/default.nix
index 8252bc267a02..f5a84cdf1d3c 100644
--- a/pkgs/development/python-modules/matrix-common/default.nix
+++ b/pkgs/development/python-modules/matrix-common/default.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, lib
+{ lib
 , buildPythonPackage
 , fetchPypi
 , setuptools
diff --git a/pkgs/development/python-modules/mccabe/default.nix b/pkgs/development/python-modules/mccabe/default.nix
index 2a7d2d396f37..fbe7b594705f 100644
--- a/pkgs/development/python-modules/mccabe/default.nix
+++ b/pkgs/development/python-modules/mccabe/default.nix
@@ -2,8 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , pytest
-, hypothesis
-, hypothesmith
 , python
 }:
 
diff --git a/pkgs/development/python-modules/mdx-truly-sane-lists/default.nix b/pkgs/development/python-modules/mdx-truly-sane-lists/default.nix
index 823d1e26efef..30337b52854c 100644
--- a/pkgs/development/python-modules/mdx-truly-sane-lists/default.nix
+++ b/pkgs/development/python-modules/mdx-truly-sane-lists/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, fetchpatch
 , markdown
 , python
 }:
diff --git a/pkgs/development/python-modules/meep/default.nix b/pkgs/development/python-modules/meep/default.nix
index 021121a44ac2..8cec9db69029 100644
--- a/pkgs/development/python-modules/meep/default.nix
+++ b/pkgs/development/python-modules/meep/default.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, lib
+{ lib
 , buildPythonPackage
 , fetchFromGitHub
 , autoreconfHook
diff --git a/pkgs/development/python-modules/meross-iot/default.nix b/pkgs/development/python-modules/meross-iot/default.nix
index 5de72c96f163..adc1761ea72e 100644
--- a/pkgs/development/python-modules/meross-iot/default.nix
+++ b/pkgs/development/python-modules/meross-iot/default.nix
@@ -3,7 +3,6 @@
 , buildPythonPackage
 , fetchFromGitHub
 , paho-mqtt
-, pytestCheckHook
 , pythonOlder
 , requests
 , retrying
diff --git a/pkgs/development/python-modules/meson-python/default.nix b/pkgs/development/python-modules/meson-python/default.nix
index 20008b2b5341..7a2c267ba2c9 100644
--- a/pkgs/development/python-modules/meson-python/default.nix
+++ b/pkgs/development/python-modules/meson-python/default.nix
@@ -1,8 +1,6 @@
 { lib
-, stdenv
 , buildPythonPackage
 , fetchPypi
-, colorama
 , meson
 , ninja
 , pyproject-metadata
diff --git a/pkgs/development/python-modules/migen/default.nix b/pkgs/development/python-modules/migen/default.nix
index 0bbecefff967..af712cea326d 100644
--- a/pkgs/development/python-modules/migen/default.nix
+++ b/pkgs/development/python-modules/migen/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchFromGitHub
 , colorama
 }:
diff --git a/pkgs/development/python-modules/mitmproxy-wireguard/default.nix b/pkgs/development/python-modules/mitmproxy-wireguard/default.nix
index 47c3a230cdd8..0d5d48153ee5 100644
--- a/pkgs/development/python-modules/mitmproxy-wireguard/default.nix
+++ b/pkgs/development/python-modules/mitmproxy-wireguard/default.nix
@@ -3,7 +3,6 @@
 , fetchFromGitHub
 , stdenv
 , darwin
-, pytestCheckHook
 , pythonOlder
 , rustPlatform
 , setuptools-rust
diff --git a/pkgs/development/python-modules/mkdocs-exclude/default.nix b/pkgs/development/python-modules/mkdocs-exclude/default.nix
index e959a15e4702..6d781e18c004 100644
--- a/pkgs/development/python-modules/mkdocs-exclude/default.nix
+++ b/pkgs/development/python-modules/mkdocs-exclude/default.nix
@@ -1,5 +1,4 @@
 { lib
-, callPackage
 , buildPythonPackage
 , fetchFromGitHub
 , mkdocs
diff --git a/pkgs/development/python-modules/mkdocs-macros/default.nix b/pkgs/development/python-modules/mkdocs-macros/default.nix
index e55d1b0801ae..608eba6d7362 100644
--- a/pkgs/development/python-modules/mkdocs-macros/default.nix
+++ b/pkgs/development/python-modules/mkdocs-macros/default.nix
@@ -3,13 +3,10 @@
 , buildPythonPackage
 , fetchPypi
 , mkdocs
-, mkdocs-macros
-, mkdocs-material
 , jinja2
 , python-dateutil
 , termcolor
 , pyyaml
-, runCommand
 , setuptools
 }:
 
diff --git a/pkgs/development/python-modules/mkdocs-macros/mkdocs-macros-test.nix b/pkgs/development/python-modules/mkdocs-macros/mkdocs-macros-test.nix
index 8a53933b19af..4136dc7023c4 100644
--- a/pkgs/development/python-modules/mkdocs-macros/mkdocs-macros-test.nix
+++ b/pkgs/development/python-modules/mkdocs-macros/mkdocs-macros-test.nix
@@ -1,8 +1,6 @@
 { lib
-, callPackage
 , buildPythonPackage
 , fetchPypi
-, runCommand
 , setuptools
 }:
 
diff --git a/pkgs/development/python-modules/mkdocs-material/default.nix b/pkgs/development/python-modules/mkdocs-material/default.nix
index a17f10e863f6..18464df71e88 100644
--- a/pkgs/development/python-modules/mkdocs-material/default.nix
+++ b/pkgs/development/python-modules/mkdocs-material/default.nix
@@ -1,5 +1,4 @@
 { lib
-, callPackage
 , buildPythonPackage
 , fetchFromGitHub
 , colorama
diff --git a/pkgs/development/python-modules/mkdocs-minify/default.nix b/pkgs/development/python-modules/mkdocs-minify/default.nix
index 462768eed799..1c149eb72a6a 100644
--- a/pkgs/development/python-modules/mkdocs-minify/default.nix
+++ b/pkgs/development/python-modules/mkdocs-minify/default.nix
@@ -1,5 +1,4 @@
 { lib
-, callPackage
 , buildPythonPackage
 , fetchFromGitHub
 , mkdocs
diff --git a/pkgs/development/python-modules/mkdocs-redirects/default.nix b/pkgs/development/python-modules/mkdocs-redirects/default.nix
index 9a428f158e6c..a0d994af1c35 100644
--- a/pkgs/development/python-modules/mkdocs-redirects/default.nix
+++ b/pkgs/development/python-modules/mkdocs-redirects/default.nix
@@ -1,5 +1,4 @@
 { lib
-, callPackage
 , buildPythonPackage
 , fetchFromGitHub
 , mkdocs
diff --git a/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix b/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix
index cb2f6979db5c..2cbeb18c8183 100644
--- a/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix
+++ b/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix
@@ -1,5 +1,4 @@
 { buildPythonPackage
-, drawio-headless
 , fetchPypi
 , isPy3k
 , lib
diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
index acce882d87c7..24000b54d8a7 100644
--- a/pkgs/development/python-modules/mlflow/default.nix
+++ b/pkgs/development/python-modules/mlflow/default.nix
@@ -6,7 +6,6 @@
 , databricks-cli
 , docker
 , entrypoints
-, fetchpatch
 , fetchPypi
 , flask
 , gitpython
diff --git a/pkgs/development/python-modules/mock/default.nix b/pkgs/development/python-modules/mock/default.nix
index e12ed6d6b04b..8e206b39b51e 100644
--- a/pkgs/development/python-modules/mock/default.nix
+++ b/pkgs/development/python-modules/mock/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , fetchpatch
-, python
 , pythonOlder
 , pytest
 , unittestCheckHook
diff --git a/pkgs/development/python-modules/mocket/default.nix b/pkgs/development/python-modules/mocket/default.nix
index ff8d2856cc99..9dd613e25920 100644
--- a/pkgs/development/python-modules/mocket/default.nix
+++ b/pkgs/development/python-modules/mocket/default.nix
@@ -8,7 +8,6 @@
 , gevent
 , httptools
 , httpx
-, isPy3k
 , pook
 , pytest-mock
 , pytestCheckHook
diff --git a/pkgs/development/python-modules/moto/default.nix b/pkgs/development/python-modules/moto/default.nix
index b029f9cad44e..1a1e979a7904 100644
--- a/pkgs/development/python-modules/moto/default.nix
+++ b/pkgs/development/python-modules/moto/default.nix
@@ -34,7 +34,6 @@
 # tests
 , freezegun
 , pytestCheckHook
-, pytest-xdist
 , sure
 }:
 
diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
index 97a7aed915e1..5c45dcf0ffb5 100644
--- a/pkgs/development/python-modules/mpi4py/default.nix
+++ b/pkgs/development/python-modules/mpi4py/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchPypi, fetchpatch, python, buildPythonPackage, mpi, openssh }:
+{ lib, fetchPypi, python, buildPythonPackage, mpi, openssh }:
 
 buildPythonPackage rec {
   pname = "mpi4py";
diff --git a/pkgs/development/python-modules/mpv/default.nix b/pkgs/development/python-modules/mpv/default.nix
index c79842de3db9..77d5b9d2f083 100644
--- a/pkgs/development/python-modules/mpv/default.nix
+++ b/pkgs/development/python-modules/mpv/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, buildPythonPackage, fetchFromGitHub, python, isPy27
+{ lib, stdenv, buildPythonPackage, fetchFromGitHub, isPy27
 , mpv
 }:
 
diff --git a/pkgs/development/python-modules/msgspec/default.nix b/pkgs/development/python-modules/msgspec/default.nix
index 075089f02724..d8400d3096cc 100644
--- a/pkgs/development/python-modules/msgspec/default.nix
+++ b/pkgs/development/python-modules/msgspec/default.nix
@@ -1,8 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, msgpack
-, pytestCheckHook
 , pythonOlder
 }:
 
diff --git a/pkgs/development/python-modules/mysql-connector/default.nix b/pkgs/development/python-modules/mysql-connector/default.nix
index a96bd21cc0ec..5277a4be6607 100644
--- a/pkgs/development/python-modules/mysql-connector/default.nix
+++ b/pkgs/development/python-modules/mysql-connector/default.nix
@@ -1,7 +1,5 @@
-{ stdenv
-, lib
+{ lib
 , buildPythonPackage
-, django
 , dnspython
 , fetchFromGitHub
 , protobuf
diff --git a/pkgs/development/python-modules/napari-npe2/default.nix b/pkgs/development/python-modules/napari-npe2/default.nix
index dacfc5f2847e..fabb2a01e576 100644
--- a/pkgs/development/python-modules/napari-npe2/default.nix
+++ b/pkgs/development/python-modules/napari-npe2/default.nix
@@ -5,7 +5,6 @@
 , fetchFromGitHub
 , magicgui
 , napari # reverse dependency, for tests
-, psygnal
 , pydantic
 , pythonOlder
 , pytomlpp
diff --git a/pkgs/development/python-modules/napari-plugin-engine/default.nix b/pkgs/development/python-modules/napari-plugin-engine/default.nix
index 8b9a015e0065..8ace44e61322 100644
--- a/pkgs/development/python-modules/napari-plugin-engine/default.nix
+++ b/pkgs/development/python-modules/napari-plugin-engine/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchFromGitHub
 , setuptools-scm
-, pytestCheckHook
 , pythonOlder
 }:
 
diff --git a/pkgs/development/python-modules/nbconvert/default.nix b/pkgs/development/python-modules/nbconvert/default.nix
index 54632a502573..a2631e95264c 100644
--- a/pkgs/development/python-modules/nbconvert/default.nix
+++ b/pkgs/development/python-modules/nbconvert/default.nix
@@ -3,7 +3,6 @@
 , buildPythonPackage
 , defusedxml
 , fetchPypi
-, fetchpatch
 , fetchurl
 , hatchling
 , importlib-metadata
diff --git a/pkgs/development/python-modules/nbval/default.nix b/pkgs/development/python-modules/nbval/default.nix
index 8fa86e50d1ff..b1159a6cf191 100644
--- a/pkgs/development/python-modules/nbval/default.nix
+++ b/pkgs/development/python-modules/nbval/default.nix
@@ -8,7 +8,6 @@
 , nbformat
 , pytestCheckHook
 , pytest
-, six
 , glibcLocales
 , matplotlib
 , sympy
diff --git a/pkgs/development/python-modules/netmiko/default.nix b/pkgs/development/python-modules/netmiko/default.nix
index 7258acb2aad1..301298c2b701 100644
--- a/pkgs/development/python-modules/netmiko/default.nix
+++ b/pkgs/development/python-modules/netmiko/default.nix
@@ -1,5 +1,5 @@
 { lib, buildPythonPackage, fetchPypi, setuptools, paramiko, scp, tenacity
-, textfsm, ntc-templates, pyserial, pytestCheckHook, pyyaml }:
+, textfsm, ntc-templates, pyserial, pyyaml }:
 
 buildPythonPackage rec {
   pname = "netmiko";
diff --git a/pkgs/development/python-modules/nianet/default.nix b/pkgs/development/python-modules/nianet/default.nix
index 4adca2e5b701..bb434c4593cc 100644
--- a/pkgs/development/python-modules/nianet/default.nix
+++ b/pkgs/development/python-modules/nianet/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, matplotlib
 , niapy
 , numpy
 , poetry-core
diff --git a/pkgs/development/python-modules/nibe/default.nix b/pkgs/development/python-modules/nibe/default.nix
index 7c29e3e2e7b9..f614b12b1825 100644
--- a/pkgs/development/python-modules/nibe/default.nix
+++ b/pkgs/development/python-modules/nibe/default.nix
@@ -1,5 +1,4 @@
 { lib
-, aiohttp
 , aresponses
 , async-modbus
 , async-timeout
diff --git a/pkgs/development/python-modules/nmapthon2/default.nix b/pkgs/development/python-modules/nmapthon2/default.nix
index 4c8a66c91a55..183acc63705e 100644
--- a/pkgs/development/python-modules/nmapthon2/default.nix
+++ b/pkgs/development/python-modules/nmapthon2/default.nix
@@ -1,5 +1,4 @@
 { lib
-, appdirs
 , buildPythonPackage
 , fetchFromGitHub
 , pytestCheckHook
diff --git a/pkgs/development/python-modules/notebook/default.nix b/pkgs/development/python-modules/notebook/default.nix
index 5e0d4a1b064a..2b86b51501eb 100644
--- a/pkgs/development/python-modules/notebook/default.nix
+++ b/pkgs/development/python-modules/notebook/default.nix
@@ -5,7 +5,6 @@
 , fetchPypi
 , argon2-cffi
 , glibcLocales
-, mock
 , jinja2
 , tornado
 , ipython_genutils
diff --git a/pkgs/development/python-modules/numdifftools/default.nix b/pkgs/development/python-modules/numdifftools/default.nix
index fced2ae4cead..b782030c791f 100644
--- a/pkgs/development/python-modules/numdifftools/default.nix
+++ b/pkgs/development/python-modules/numdifftools/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchFromGitHub
 , numpy
-, pytestCheckHook
 , pythonOlder
 , scipy
 }:
diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index d18a93e1509c..401a1120527a 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -1,6 +1,5 @@
 { lib
 , fetchPypi
-, fetchpatch
 , python
 , buildPythonPackage
 , gfortran
diff --git a/pkgs/development/python-modules/nxt-python/default.nix b/pkgs/development/python-modules/nxt-python/default.nix
index 880111a4ed75..396922884060 100644
--- a/pkgs/development/python-modules/nxt-python/default.nix
+++ b/pkgs/development/python-modules/nxt-python/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchgit
-, isPy3k
 , pyusb
 , pybluez
 , pytest
diff --git a/pkgs/development/python-modules/oasatelematics/default.nix b/pkgs/development/python-modules/oasatelematics/default.nix
index c4d7ca121387..f86461b97bd3 100644
--- a/pkgs/development/python-modules/oasatelematics/default.nix
+++ b/pkgs/development/python-modules/oasatelematics/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pytestCheckHook
 , pythonOlder
 , requests
 }:
diff --git a/pkgs/development/python-modules/objsize/default.nix b/pkgs/development/python-modules/objsize/default.nix
index 18efa2b3494a..315a643b006a 100644
--- a/pkgs/development/python-modules/objsize/default.nix
+++ b/pkgs/development/python-modules/objsize/default.nix
@@ -1,5 +1,4 @@
 { lib
-, python
 , buildPythonPackage
 , fetchFromGitHub
 }:
diff --git a/pkgs/development/python-modules/okta/default.nix b/pkgs/development/python-modules/okta/default.nix
index 13c2be3a809c..4998169ff184 100644
--- a/pkgs/development/python-modules/okta/default.nix
+++ b/pkgs/development/python-modules/okta/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , buildPythonPackage
 , fetchPypi
 # install requirements
diff --git a/pkgs/development/python-modules/online-judge-api-client/default.nix b/pkgs/development/python-modules/online-judge-api-client/default.nix
index 5a96133a0daa..081638d5df8c 100644
--- a/pkgs/development/python-modules/online-judge-api-client/default.nix
+++ b/pkgs/development/python-modules/online-judge-api-client/default.nix
@@ -10,7 +10,6 @@
 , markdown
 , python
 , requests
-, substituteAll
 , toml
 }:
 
diff --git a/pkgs/development/python-modules/onnx/default.nix b/pkgs/development/python-modules/onnx/default.nix
index 2b9bce880153..85adb50fdfdc 100644
--- a/pkgs/development/python-modules/onnx/default.nix
+++ b/pkgs/development/python-modules/onnx/default.nix
@@ -1,7 +1,5 @@
 { lib
 , buildPythonPackage
-, python3
-, bash
 , cmake
 , fetchFromGitHub
 , gtest
diff --git a/pkgs/development/python-modules/openapi-core/default.nix b/pkgs/development/python-modules/openapi-core/default.nix
index e024138b4cfb..ea1813103eb7 100644
--- a/pkgs/development/python-modules/openapi-core/default.nix
+++ b/pkgs/development/python-modules/openapi-core/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , django
-, djangorestframework
 , falcon
 , fetchFromGitHub
 , flask
diff --git a/pkgs/development/python-modules/openapi-schema-validator/default.nix b/pkgs/development/python-modules/openapi-schema-validator/default.nix
index 456f57e3309d..6af246ae2dc7 100644
--- a/pkgs/development/python-modules/openapi-schema-validator/default.nix
+++ b/pkgs/development/python-modules/openapi-schema-validator/default.nix
@@ -3,7 +3,6 @@
 , fetchFromGitHub
 , poetry-core
 , pytestCheckHook
-, isodate
 , jsonschema
 , rfc3339-validator
 }:
diff --git a/pkgs/development/python-modules/openapi-spec-validator/default.nix b/pkgs/development/python-modules/openapi-spec-validator/default.nix
index 4624bdaae471..daa20a9cf934 100644
--- a/pkgs/development/python-modules/openapi-spec-validator/default.nix
+++ b/pkgs/development/python-modules/openapi-spec-validator/default.nix
@@ -16,7 +16,6 @@
 , requests
 
 # tests
-, mock
 , pytestCheckHook
 }:
 
diff --git a/pkgs/development/python-modules/opencensus/default.nix b/pkgs/development/python-modules/opencensus/default.nix
index c8340a0142bd..1c50df396b09 100644
--- a/pkgs/development/python-modules/opencensus/default.nix
+++ b/pkgs/development/python-modules/opencensus/default.nix
@@ -1,7 +1,6 @@
 { buildPythonPackage
 , fetchPypi
 , lib
-, unittestCheckHook
 , google-api-core
 , opencensus-context
 }:
diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
index 65931f770a2f..1abc8da5aa04 100644
--- a/pkgs/development/python-modules/opensfm/default.nix
+++ b/pkgs/development/python-modules/opensfm/default.nix
@@ -2,7 +2,6 @@
 , stdenv
 , buildPythonPackage
 , fetchFromGitHub
-, fetchpatch
 , cmake
 , opencv4
 , ceres-solver
diff --git a/pkgs/development/python-modules/opentimestamps/default.nix b/pkgs/development/python-modules/opentimestamps/default.nix
index fbd3b2852eed..e1f573691f32 100644
--- a/pkgs/development/python-modules/opentimestamps/default.nix
+++ b/pkgs/development/python-modules/opentimestamps/default.nix
@@ -2,7 +2,6 @@
 , bitcoinlib
 , buildPythonPackage
 , fetchFromGitHub
-, git
 , gitpython
 , pycryptodomex
 , pytestCheckHook
diff --git a/pkgs/development/python-modules/optax/tests.nix b/pkgs/development/python-modules/optax/tests.nix
index 59fed40bdf08..fa070595239f 100644
--- a/pkgs/development/python-modules/optax/tests.nix
+++ b/pkgs/development/python-modules/optax/tests.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, buildPythonPackage
+{ buildPythonPackage
 , dm-haiku
 , pytest-xdist
 , pytestCheckHook
diff --git a/pkgs/development/python-modules/osc-lib/default.nix b/pkgs/development/python-modules/osc-lib/default.nix
index f9cc5d0416e0..33903203cf9f 100644
--- a/pkgs/development/python-modules/osc-lib/default.nix
+++ b/pkgs/development/python-modules/osc-lib/default.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, lib
+{ lib
 , buildPythonPackage
 , fetchFromGitHub
 , cliff
diff --git a/pkgs/development/python-modules/packbits/default.nix b/pkgs/development/python-modules/packbits/default.nix
index 561903e8f5fd..345851cebb60 100644
--- a/pkgs/development/python-modules/packbits/default.nix
+++ b/pkgs/development/python-modules/packbits/default.nix
@@ -1,10 +1,5 @@
-{ stdenv
-, buildPythonPackage
+{ buildPythonPackage
 , fetchPypi
-, pyparsing
-, six
-, pytest
-, pretend
 , lib
 }:
 
diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
index b852a7f82c03..d81937c8d9ab 100644
--- a/pkgs/development/python-modules/pandas/default.nix
+++ b/pkgs/development/python-modules/pandas/default.nix
@@ -8,10 +8,6 @@
 , numpy
 , python-dateutil
 , pytz
-, scipy
-, sqlalchemy
-, tables
-, xlrd
 , xlwt
 # Test inputs
 , glibcLocales
diff --git a/pkgs/development/python-modules/papis/default.nix b/pkgs/development/python-modules/papis/default.nix
index 8e84896079c1..551fb14e2557 100644
--- a/pkgs/development/python-modules/papis/default.nix
+++ b/pkgs/development/python-modules/papis/default.nix
@@ -19,7 +19,6 @@
 , pytestCheckHook
 , python-doi
 , python-slugify
-, pythonAtLeast
 , pythonOlder
 , pyyaml
 , requests
diff --git a/pkgs/development/python-modules/parametrize-from-file/default.nix b/pkgs/development/python-modules/parametrize-from-file/default.nix
index 38370a1c805a..1d1e57089094 100644
--- a/pkgs/development/python-modules/parametrize-from-file/default.nix
+++ b/pkgs/development/python-modules/parametrize-from-file/default.nix
@@ -3,7 +3,6 @@
 , fetchPypi
 , fetchpatch
 , pytestCheckHook
-, coveralls
 , numpy
 , decopatch
 , more-itertools
diff --git a/pkgs/development/python-modules/paramiko/default.nix b/pkgs/development/python-modules/paramiko/default.nix
index a578566019aa..390b84053c29 100644
--- a/pkgs/development/python-modules/paramiko/default.nix
+++ b/pkgs/development/python-modules/paramiko/default.nix
@@ -9,7 +9,6 @@
 , mock
 , pyasn1
 , pynacl
-, pytest-relaxed
 , pytestCheckHook
 , six
 }:
diff --git a/pkgs/development/python-modules/parsedmarc/default.nix b/pkgs/development/python-modules/parsedmarc/default.nix
index 5002f564094c..258bdd1661e4 100644
--- a/pkgs/development/python-modules/parsedmarc/default.nix
+++ b/pkgs/development/python-modules/parsedmarc/default.nix
@@ -3,7 +3,6 @@
 , fetchurl
 , lib
 , nixosTests
-, python
 , pythonOlder
 
 # pythonPackages
diff --git a/pkgs/development/python-modules/parso/default.nix b/pkgs/development/python-modules/parso/default.nix
index fe31d7d74671..e96a0a9dab33 100644
--- a/pkgs/development/python-modules/parso/default.nix
+++ b/pkgs/development/python-modules/parso/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, fetchpatch
 , pythonAtLeast
 , pythonOlder
 , pytestCheckHook
diff --git a/pkgs/development/python-modules/particle/default.nix b/pkgs/development/python-modules/particle/default.nix
index 1a9f4fef309b..4925cbc76275 100644
--- a/pkgs/development/python-modules/particle/default.nix
+++ b/pkgs/development/python-modules/particle/default.nix
@@ -1,7 +1,6 @@
 { lib
 , attrs
 , buildPythonPackage
-, fetchFromGitHub
 , fetchPypi
 , hatch-vcs
 , hatchling
@@ -9,7 +8,6 @@
 , pandas
 , pytestCheckHook
 , pythonOlder
-, setuptools-scm
 , tabulate
 }:
 
diff --git a/pkgs/development/python-modules/pastescript/default.nix b/pkgs/development/python-modules/pastescript/default.nix
index 27933066c7b7..25f745bab2e8 100644
--- a/pkgs/development/python-modules/pastescript/default.nix
+++ b/pkgs/development/python-modules/pastescript/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , nose
-, python
 , pytestCheckHook
 , six
 , paste
diff --git a/pkgs/development/python-modules/path/default.nix b/pkgs/development/python-modules/path/default.nix
index 93f1fbcabe55..a302b41f5220 100644
--- a/pkgs/development/python-modules/path/default.nix
+++ b/pkgs/development/python-modules/path/default.nix
@@ -8,7 +8,6 @@
 
 # tests
 , pytestCheckHook
-, appdirs
 , packaging
 }:
 
diff --git a/pkgs/development/python-modules/pathspec/default.nix b/pkgs/development/python-modules/pathspec/default.nix
index 539da37ba0fd..668056f77c13 100644
--- a/pkgs/development/python-modules/pathspec/default.nix
+++ b/pkgs/development/python-modules/pathspec/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, pythonOlder
 , flit-core
 , unittestCheckHook
 }:
diff --git a/pkgs/development/python-modules/pathy/default.nix b/pkgs/development/python-modules/pathy/default.nix
index feb347b797c7..965fef3e5de5 100644
--- a/pkgs/development/python-modules/pathy/default.nix
+++ b/pkgs/development/python-modules/pathy/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, fetchpatch
 , google-cloud-storage
 , mock
 , pytestCheckHook
diff --git a/pkgs/development/python-modules/pc-ble-driver-py/default.nix b/pkgs/development/python-modules/pc-ble-driver-py/default.nix
index 61072507e294..15568c660d0a 100644
--- a/pkgs/development/python-modules/pc-ble-driver-py/default.nix
+++ b/pkgs/development/python-modules/pc-ble-driver-py/default.nix
@@ -6,7 +6,6 @@
 , fetchFromGitHub
 , git
 , pc-ble-driver
-, pythonAtLeast
 , pythonOlder
 , scikit-build
 , setuptools
diff --git a/pkgs/development/python-modules/pcapy-ng/default.nix b/pkgs/development/python-modules/pcapy-ng/default.nix
index da490bd304eb..59ae72ae09e1 100644
--- a/pkgs/development/python-modules/pcapy-ng/default.nix
+++ b/pkgs/development/python-modules/pcapy-ng/default.nix
@@ -5,7 +5,6 @@
 , libpcap
 , pkgconfig
 , pytestCheckHook
-, python
 , pythonOlder
 }:
 
diff --git a/pkgs/development/python-modules/pcodedmp/default.nix b/pkgs/development/python-modules/pcodedmp/default.nix
index c87cebe0f23b..91f9dd72e1d0 100644
--- a/pkgs/development/python-modules/pcodedmp/default.nix
+++ b/pkgs/development/python-modules/pcodedmp/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pytestCheckHook
 , pythonOlder
 }:
 
diff --git a/pkgs/development/python-modules/pdm-pep517/default.nix b/pkgs/development/python-modules/pdm-pep517/default.nix
index f07e3ca82faa..1156b337382e 100644
--- a/pkgs/development/python-modules/pdm-pep517/default.nix
+++ b/pkgs/development/python-modules/pdm-pep517/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchPypi
 , git
 , pytestCheckHook
diff --git a/pkgs/development/python-modules/pdoc/default.nix b/pkgs/development/python-modules/pdoc/default.nix
index cb3062b72971..8fc98a1bb875 100644
--- a/pkgs/development/python-modules/pdoc/default.nix
+++ b/pkgs/development/python-modules/pdoc/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , buildPythonPackage
 , pythonOlder
 , fetchFromGitHub
diff --git a/pkgs/development/python-modules/pdoc3/default.nix b/pkgs/development/python-modules/pdoc3/default.nix
index 1c3e5ef08af6..d583b92a200e 100644
--- a/pkgs/development/python-modules/pdoc3/default.nix
+++ b/pkgs/development/python-modules/pdoc3/default.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, lib
+{ lib
 , buildPythonPackage
 , fetchPypi
 , fetchpatch
diff --git a/pkgs/development/python-modules/pgsanity/default.nix b/pkgs/development/python-modules/pgsanity/default.nix
index 4660461e91c1..5a654b60d852 100644
--- a/pkgs/development/python-modules/pgsanity/default.nix
+++ b/pkgs/development/python-modules/pgsanity/default.nix
@@ -1,5 +1,4 @@
 { lib
-, python
 , fetchPypi
 , buildPythonPackage
 , postgresql
diff --git a/pkgs/development/python-modules/phonemizer/default.nix b/pkgs/development/python-modules/phonemizer/default.nix
index 2e8dcb85570b..61051ee76243 100644
--- a/pkgs/development/python-modules/phonemizer/default.nix
+++ b/pkgs/development/python-modules/phonemizer/default.nix
@@ -9,7 +9,6 @@
 , dlinfo
 , typing-extensions
 , espeak-ng
-, pytestCheckHook
 , pytest-cov
 }:
 
diff --git a/pkgs/development/python-modules/piano-transcription-inference/default.nix b/pkgs/development/python-modules/piano-transcription-inference/default.nix
index be46384649be..c42d80fb392a 100644
--- a/pkgs/development/python-modules/piano-transcription-inference/default.nix
+++ b/pkgs/development/python-modules/piano-transcription-inference/default.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, lib
+{ lib
 , buildPythonPackage
 , fetchPypi
 , fetchpatch
diff --git a/pkgs/development/python-modules/picobox/default.nix b/pkgs/development/python-modules/picobox/default.nix
index 176c86e84f07..0875f15d87a1 100644
--- a/pkgs/development/python-modules/picobox/default.nix
+++ b/pkgs/development/python-modules/picobox/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, fetchpatch
 , flask
 , hatchling
 , hatch-vcs
diff --git a/pkgs/development/python-modules/pillow-simd/default.nix b/pkgs/development/python-modules/pillow-simd/default.nix
index 746496ff2855..e0d41c962121 100644
--- a/pkgs/development/python-modules/pillow-simd/default.nix
+++ b/pkgs/development/python-modules/pillow-simd/default.nix
@@ -1,6 +1,4 @@
-{ lib, stdenv, buildPythonPackage, fetchFromGitHub, isPyPy, isPy3k
-, olefile, freetype, libjpeg, zlib, libtiff, libwebp, libxcrypt, tcl, lcms2
-, libxcb, tk, libX11, openjpeg, libimagequant, pyroma, numpy, defusedxml
+{ lib, stdenv, fetchFromGitHub, isPy3k
 , pytestCheckHook
 }@args:
 
diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
index 6dc894c0a4ca..441c09d81407 100644
--- a/pkgs/development/python-modules/pillow/default.nix
+++ b/pkgs/development/python-modules/pillow/default.nix
@@ -1,11 +1,7 @@
 { lib
-, stdenv
-, buildPythonPackage
 , pythonOlder
 , fetchPypi
-, isPyPy
-, defusedxml, olefile, freetype, libjpeg, zlib, libtiff, libwebp, libxcrypt, tcl, lcms2, tk, libX11
-, libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
+, pytestCheckHook
 # for passthru.tests
 , imageio, matplotlib, pilkit, pydicom, reportlab
 }@args:
diff --git a/pkgs/development/python-modules/pillow/generic.nix b/pkgs/development/python-modules/pillow/generic.nix
index 95ecce0522c3..b4e95b472807 100644
--- a/pkgs/development/python-modules/pillow/generic.nix
+++ b/pkgs/development/python-modules/pillow/generic.nix
@@ -1,6 +1,5 @@
 { pname
 , version
-, disabled
 , src
 , patches ? []
 , meta
diff --git a/pkgs/development/python-modules/pint-pandas/default.nix b/pkgs/development/python-modules/pint-pandas/default.nix
index 18e497f00f41..d6d717c041ec 100644
--- a/pkgs/development/python-modules/pint-pandas/default.nix
+++ b/pkgs/development/python-modules/pint-pandas/default.nix
@@ -2,7 +2,6 @@
 , lib
 , buildPythonPackage
 , fetchFromGitHub
-, fetchpatch
 , setuptools
 , pint
 , pandas
diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix
index 5ee12b7a223d..a4262df9aea9 100644
--- a/pkgs/development/python-modules/pipx/default.nix
+++ b/pkgs/development/python-modules/pipx/default.nix
@@ -5,7 +5,6 @@
 , hatchling
 , importlib-metadata
 , packaging
-, pip
 , platformdirs
 , pytestCheckHook
 , pythonOlder
diff --git a/pkgs/development/python-modules/polarizationsolver/default.nix b/pkgs/development/python-modules/polarizationsolver/default.nix
index d7385bd9f642..13a5b6ce578b 100644
--- a/pkgs/development/python-modules/polarizationsolver/default.nix
+++ b/pkgs/development/python-modules/polarizationsolver/default.nix
@@ -1,7 +1,6 @@
 { buildPythonPackage
 , lib
 , fetchFromGitLab
-, python
 , numpy
 , scipy
 , periodictable
diff --git a/pkgs/development/python-modules/pomegranate/default.nix b/pkgs/development/python-modules/pomegranate/default.nix
index 8c94f8bd1a67..7e4f60bdf2d1 100644
--- a/pkgs/development/python-modules/pomegranate/default.nix
+++ b/pkgs/development/python-modules/pomegranate/default.nix
@@ -2,7 +2,6 @@
 , lib
 , buildPythonPackage
 , fetchFromGitHub
-, fetchpatch
 , numpy
 , scipy
 , cython
diff --git a/pkgs/development/python-modules/potentials/default.nix b/pkgs/development/python-modules/potentials/default.nix
index e6b1d2b37e17..6ca8be47f23a 100644
--- a/pkgs/development/python-modules/potentials/default.nix
+++ b/pkgs/development/python-modules/potentials/default.nix
@@ -10,7 +10,6 @@
 , matplotlib
 , numpy
 , pandas
-, pytestCheckHook
 , pythonOlder
 , requests
 , scipy
diff --git a/pkgs/development/python-modules/preshed/default.nix b/pkgs/development/python-modules/preshed/default.nix
index b253525aacd1..18c487045c4e 100644
--- a/pkgs/development/python-modules/preshed/default.nix
+++ b/pkgs/development/python-modules/preshed/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , cymem
 , cython
-, python
 , fetchPypi
 , murmurhash
 , pytestCheckHook
diff --git a/pkgs/development/python-modules/ptpython/default.nix b/pkgs/development/python-modules/ptpython/default.nix
index 355171856fbd..bf217fb2bcd5 100644
--- a/pkgs/development/python-modules/ptpython/default.nix
+++ b/pkgs/development/python-modules/ptpython/default.nix
@@ -5,7 +5,6 @@
 , appdirs
 , black
 , importlib-metadata
-, isPy3k
 , jedi
 , prompt-toolkit
 , pygments
diff --git a/pkgs/development/python-modules/pulumi-aws/default.nix b/pkgs/development/python-modules/pulumi-aws/default.nix
index ae388396fd3f..6585ff105e68 100644
--- a/pkgs/development/python-modules/pulumi-aws/default.nix
+++ b/pkgs/development/python-modules/pulumi-aws/default.nix
@@ -1,8 +1,6 @@
 { lib
-, stdenv
 , buildPythonPackage
 , fetchFromGitHub
-, fetchpatch
 , parver
 , pulumi
 , pythonOlder
diff --git a/pkgs/development/python-modules/pulumi/default.nix b/pkgs/development/python-modules/pulumi/default.nix
index 68e5391b9691..a8d9a1d49779 100644
--- a/pkgs/development/python-modules/pulumi/default.nix
+++ b/pkgs/development/python-modules/pulumi/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, fetchFromGitHub
 , protobuf
 , dill
 , grpcio
diff --git a/pkgs/development/python-modules/pure-protobuf/default.nix b/pkgs/development/python-modules/pure-protobuf/default.nix
index afd2835475cb..2017c3dccab9 100644
--- a/pkgs/development/python-modules/pure-protobuf/default.nix
+++ b/pkgs/development/python-modules/pure-protobuf/default.nix
@@ -2,8 +2,6 @@
 , buildPythonPackage
 , pythonOlder
 , fetchFromGitHub
-, setuptools-scm
-, toml
 , pytestCheckHook
 , pytest-benchmark
 , hatch-vcs
diff --git a/pkgs/development/python-modules/pushover-complete/default.nix b/pkgs/development/python-modules/pushover-complete/default.nix
index 33741f9f2924..227e77c36ced 100644
--- a/pkgs/development/python-modules/pushover-complete/default.nix
+++ b/pkgs/development/python-modules/pushover-complete/default.nix
@@ -5,7 +5,6 @@
 , requests
 , six
 , pytestCheckHook
-, pythonOlder
 , requests-toolbelt
 , responses
 }:
diff --git a/pkgs/development/python-modules/pushover/default.nix b/pkgs/development/python-modules/pushover/default.nix
index 0f8a5f2779c1..fe2957f9e5fa 100644
--- a/pkgs/development/python-modules/pushover/default.nix
+++ b/pkgs/development/python-modules/pushover/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, buildPythonPackage, fetchPypi
+{ lib, buildPythonPackage, fetchPypi
 , requests }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/py-sr25519-bindings/default.nix b/pkgs/development/python-modules/py-sr25519-bindings/default.nix
index caa7708b8b41..f55a45b54241 100644
--- a/pkgs/development/python-modules/py-sr25519-bindings/default.nix
+++ b/pkgs/development/python-modules/py-sr25519-bindings/default.nix
@@ -1,6 +1,5 @@
 { lib
 , fetchFromGitHub
-, fetchpatch
 , buildPythonPackage
 , pythonOlder
 , pytestCheckHook
diff --git a/pkgs/development/python-modules/py-tree-sitter/default.nix b/pkgs/development/python-modules/py-tree-sitter/default.nix
index f8c1997220a7..e42cfa03cfe2 100644
--- a/pkgs/development/python-modules/py-tree-sitter/default.nix
+++ b/pkgs/development/python-modules/py-tree-sitter/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , buildPythonPackage
 , fetchFromGitHub
 , setuptools
diff --git a/pkgs/development/python-modules/pyahocorasick/default.nix b/pkgs/development/python-modules/pyahocorasick/default.nix
index b490f883d4cb..6de0d0562464 100644
--- a/pkgs/development/python-modules/pyahocorasick/default.nix
+++ b/pkgs/development/python-modules/pyahocorasick/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, fetchpatch
 , pytestCheckHook
 , pythonOlder
 }:
diff --git a/pkgs/development/python-modules/pychm/default.nix b/pkgs/development/python-modules/pychm/default.nix
index e9cc2c319fff..c86c49ae9194 100644
--- a/pkgs/development/python-modules/pychm/default.nix
+++ b/pkgs/development/python-modules/pychm/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, pythonOlder
 , chmlib
 }:
 
diff --git a/pkgs/development/python-modules/pycryptodomex/default.nix b/pkgs/development/python-modules/pycryptodomex/default.nix
index 9d476ea4728c..b97dd3dc0eaf 100644
--- a/pkgs/development/python-modules/pycryptodomex/default.nix
+++ b/pkgs/development/python-modules/pycryptodomex/default.nix
@@ -1,6 +1,6 @@
 { pycryptodome }:
 
-(pycryptodome.overrideAttrs (oldAttrs: rec {
+(pycryptodome.overrideAttrs (_oldAttrs: rec {
   pname = "pycryptodomex";
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/pydash/default.nix b/pkgs/development/python-modules/pydash/default.nix
index 14e7ffdfcd6e..2b25c8b391ee 100644
--- a/pkgs/development/python-modules/pydash/default.nix
+++ b/pkgs/development/python-modules/pydash/default.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, lib
+{ lib
 , buildPythonPackage
 , fetchFromGitHub
 , invoke
diff --git a/pkgs/development/python-modules/pydigiham/default.nix b/pkgs/development/python-modules/pydigiham/default.nix
index 8ae69c9bf5dc..0cf8146ec6ec 100644
--- a/pkgs/development/python-modules/pydigiham/default.nix
+++ b/pkgs/development/python-modules/pydigiham/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchFromGitHub, python, digiham, csdr, pycsdr, codecserver }:
+{ lib, buildPythonPackage, fetchFromGitHub, python, digiham, pycsdr, codecserver }:
 
 buildPythonPackage rec {
   pname = "pydigiham";
diff --git a/pkgs/development/python-modules/pydot/default.nix b/pkgs/development/python-modules/pydot/default.nix
index ac965f8404e0..beb953bd29f7 100644
--- a/pkgs/development/python-modules/pydot/default.nix
+++ b/pkgs/development/python-modules/pydot/default.nix
@@ -3,7 +3,6 @@
 , fetchPypi
 , substituteAll
 , graphviz
-, python
 , pytestCheckHook
 , chardet
 , pythonOlder
diff --git a/pkgs/development/python-modules/pydub/default.nix b/pkgs/development/python-modules/pydub/default.nix
index a7c21329b594..b4e570f95e63 100644
--- a/pkgs/development/python-modules/pydub/default.nix
+++ b/pkgs/development/python-modules/pydub/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , buildPythonPackage
 , fetchFromGitHub
 
diff --git a/pkgs/development/python-modules/pyebus/default.nix b/pkgs/development/python-modules/pyebus/default.nix
index 8659f0a38e97..9c691830bd57 100644
--- a/pkgs/development/python-modules/pyebus/default.nix
+++ b/pkgs/development/python-modules/pyebus/default.nix
@@ -2,7 +2,6 @@
 , anytree
 , buildPythonPackage
 , fetchPypi
-, pytestCheckHook
 , poetry-core
 , pythonOlder
 }:
diff --git a/pkgs/development/python-modules/pyefergy/default.nix b/pkgs/development/python-modules/pyefergy/default.nix
index 87f2abda0c0b..0e79cc6cbf4e 100644
--- a/pkgs/development/python-modules/pyefergy/default.nix
+++ b/pkgs/development/python-modules/pyefergy/default.nix
@@ -3,7 +3,6 @@
 , buildPythonPackage
 , fetchFromGitHub
 , iso4217
-, pytest-asyncio
 , pythonOlder
 , pytz
 }:
diff --git a/pkgs/development/python-modules/pyexploitdb/default.nix b/pkgs/development/python-modules/pyexploitdb/default.nix
index c59205aa3f1a..45b85388e1e8 100644
--- a/pkgs/development/python-modules/pyexploitdb/default.nix
+++ b/pkgs/development/python-modules/pyexploitdb/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , gitpython
-, pytestCheckHook
 , pythonOlder
 , requests
 }:
diff --git a/pkgs/development/python-modules/pyhanko-certvalidator/default.nix b/pkgs/development/python-modules/pyhanko-certvalidator/default.nix
index 9509f82494ca..7698f1a82f79 100644
--- a/pkgs/development/python-modules/pyhanko-certvalidator/default.nix
+++ b/pkgs/development/python-modules/pyhanko-certvalidator/default.nix
@@ -9,7 +9,6 @@
 , oscrypto
 , requests
 , uritools
-, openssl
 , pytest-asyncio
 , pytestCheckHook
 }:
diff --git a/pkgs/development/python-modules/pyinstrument/default.nix b/pkgs/development/python-modules/pyinstrument/default.nix
index 45425e1d1187..8780b29ed2fd 100644
--- a/pkgs/development/python-modules/pyinstrument/default.nix
+++ b/pkgs/development/python-modules/pyinstrument/default.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, lib
+{ lib
 , buildPythonPackage
 , fetchFromGitHub
 }:
diff --git a/pkgs/development/python-modules/pykostalpiko/default.nix b/pkgs/development/python-modules/pykostalpiko/default.nix
index 13b67271bd51..688bc0571e06 100644
--- a/pkgs/development/python-modules/pykostalpiko/default.nix
+++ b/pkgs/development/python-modules/pykostalpiko/default.nix
@@ -3,7 +3,6 @@
 , buildPythonPackage
 , click
 , fetchFromGitHub
-, pytestCheckHook
 , pythonOlder
 }:
 
diff --git a/pkgs/development/python-modules/pylama/default.nix b/pkgs/development/python-modules/pylama/default.nix
index e62d356f70ee..98b443db69d2 100644
--- a/pkgs/development/python-modules/pylama/default.nix
+++ b/pkgs/development/python-modules/pylama/default.nix
@@ -11,7 +11,6 @@
 , pyflakes
 , vulture
 , setuptools
-, isort
 , pylint
 , pytestCheckHook
 }:
diff --git a/pkgs/development/python-modules/pylibjpeg-libjpeg/default.nix b/pkgs/development/python-modules/pylibjpeg-libjpeg/default.nix
index 46dd18b109fd..c48d01e5ce85 100644
--- a/pkgs/development/python-modules/pylibjpeg-libjpeg/default.nix
+++ b/pkgs/development/python-modules/pylibjpeg-libjpeg/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , buildPythonPackage
 , fetchFromGitHub
 , pythonOlder
diff --git a/pkgs/development/python-modules/pylink-square/default.nix b/pkgs/development/python-modules/pylink-square/default.nix
index 3c282f0e60a0..334f8c5a1cc4 100644
--- a/pkgs/development/python-modules/pylink-square/default.nix
+++ b/pkgs/development/python-modules/pylink-square/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, fetchPypi
 , fetchFromGitHub
 , mock
 , psutil
diff --git a/pkgs/development/python-modules/pylnk3/default.nix b/pkgs/development/python-modules/pylnk3/default.nix
index ed50da8b0777..dff2c77a2b33 100644
--- a/pkgs/development/python-modules/pylnk3/default.nix
+++ b/pkgs/development/python-modules/pylnk3/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , pytest
-, twine
 , invoke
 , pythonOlder
 }:
diff --git a/pkgs/development/python-modules/pylru/default.nix b/pkgs/development/python-modules/pylru/default.nix
index a83f2fd3ad14..3cb137c92d67 100644
--- a/pkgs/development/python-modules/pylru/default.nix
+++ b/pkgs/development/python-modules/pylru/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pytestCheckHook
 , pythonOlder
 }:
 
diff --git a/pkgs/development/python-modules/pylsp-mypy/default.nix b/pkgs/development/python-modules/pylsp-mypy/default.nix
index 5793cccd55ba..f2acbf6076bd 100644
--- a/pkgs/development/python-modules/pylsp-mypy/default.nix
+++ b/pkgs/development/python-modules/pylsp-mypy/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, fetchpatch
 , mypy
 , pytestCheckHook
 , python-lsp-server
diff --git a/pkgs/development/python-modules/pymedio/default.nix b/pkgs/development/python-modules/pymedio/default.nix
index d7f90f9f8453..4f8c0c10b1ea 100644
--- a/pkgs/development/python-modules/pymedio/default.nix
+++ b/pkgs/development/python-modules/pymedio/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchFromGitHub
 , pythonOlder
-, pytestCheckHook
 , numpy
 }:
 
diff --git a/pkgs/development/python-modules/pymilter/default.nix b/pkgs/development/python-modules/pymilter/default.nix
index 0724161bf423..b4fc2d8a27dc 100644
--- a/pkgs/development/python-modules/pymilter/default.nix
+++ b/pkgs/development/python-modules/pymilter/default.nix
@@ -1,4 +1,4 @@
-{ lib, python, buildPythonPackage, fetchFromGitHub, libmilter, bsddb3, pydns, iana-etc, libredirect }:
+{ lib, buildPythonPackage, fetchFromGitHub, libmilter, bsddb3, pydns, iana-etc, libredirect }:
 
 buildPythonPackage rec {
   pname = "pymilter";
diff --git a/pkgs/development/python-modules/pymoo/default.nix b/pkgs/development/python-modules/pymoo/default.nix
index 637bd4dc17b3..82c8ed94917c 100644
--- a/pkgs/development/python-modules/pymoo/default.nix
+++ b/pkgs/development/python-modules/pymoo/default.nix
@@ -14,7 +14,6 @@
 , notebook
 , numba
 , numpy
-, pandas
 , scipy
 }:
 
diff --git a/pkgs/development/python-modules/pymumble/default.nix b/pkgs/development/python-modules/pymumble/default.nix
index ffb2f33b1b21..fe26b866ba78 100644
--- a/pkgs/development/python-modules/pymumble/default.nix
+++ b/pkgs/development/python-modules/pymumble/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, isPy27
 , opuslib
 , protobuf
 , pytestCheckHook
diff --git a/pkgs/development/python-modules/pynacl/default.nix b/pkgs/development/python-modules/pynacl/default.nix
index bd92adf25011..b183cfefca9a 100644
--- a/pkgs/development/python-modules/pynacl/default.nix
+++ b/pkgs/development/python-modules/pynacl/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , buildPythonPackage
 , fetchPypi
 , pytestCheckHook
diff --git a/pkgs/development/python-modules/pynamodb/default.nix b/pkgs/development/python-modules/pynamodb/default.nix
index f0d3436f354b..5e6d2854d992 100644
--- a/pkgs/development/python-modules/pynamodb/default.nix
+++ b/pkgs/development/python-modules/pynamodb/default.nix
@@ -7,7 +7,6 @@
 , pytestCheckHook
 , python-dateutil
 , pythonOlder
-, requests
 , typing-extensions
 }:
 
diff --git a/pkgs/development/python-modules/pyorthanc/default.nix b/pkgs/development/python-modules/pyorthanc/default.nix
index bbf388c56cad..3e72c1b67ef0 100644
--- a/pkgs/development/python-modules/pyorthanc/default.nix
+++ b/pkgs/development/python-modules/pyorthanc/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchFromGitHub
 , pythonOlder
-, pytestCheckHook
 , poetry-core
 , httpx
 , pydicom
diff --git a/pkgs/development/python-modules/pyosmium/default.nix b/pkgs/development/python-modules/pyosmium/default.nix
index 289f4d1c048e..2fc7fdabd552 100644
--- a/pkgs/development/python-modules/pyosmium/default.nix
+++ b/pkgs/development/python-modules/pyosmium/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchFromGitHub
 , cmake
-, python
 , libosmium
 , protozero
 , boost
diff --git a/pkgs/development/python-modules/pyproj/default.nix b/pkgs/development/python-modules/pyproj/default.nix
index 3d781098dbed..4ef29ff29762 100644
--- a/pkgs/development/python-modules/pyproj/default.nix
+++ b/pkgs/development/python-modules/pyproj/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchFromGitHub
 , fetchpatch
-, python
 , proj
 , pythonOlder
 , substituteAll
diff --git a/pkgs/development/python-modules/pyproject-api/default.nix b/pkgs/development/python-modules/pyproject-api/default.nix
index 6ca6ac25a98d..d17d9df2faa2 100644
--- a/pkgs/development/python-modules/pyproject-api/default.nix
+++ b/pkgs/development/python-modules/pyproject-api/default.nix
@@ -10,7 +10,6 @@
 
 # runtime
 , packaging
-, toml
 , tomli
 
 # docs
diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
index d98c4c695b6f..6d56f23563f7 100644
--- a/pkgs/development/python-modules/pyqt/6.x.nix
+++ b/pkgs/development/python-modules/pyqt/6.x.nix
@@ -1,7 +1,5 @@
 { lib
-, stdenv
 , buildPythonPackage
-, isPy27
 , fetchPypi
 , pkg-config
 , dbus
diff --git a/pkgs/development/python-modules/pyqtwebengine/default.nix b/pkgs/development/python-modules/pyqtwebengine/default.nix
index c11dcad4d7d3..bdcee14efdff 100644
--- a/pkgs/development/python-modules/pyqtwebengine/default.nix
+++ b/pkgs/development/python-modules/pyqtwebengine/default.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  inherit (pythonPackages) buildPythonPackage python isPy27 pyqt5 enum34 sip pyqt-builder;
+  inherit (pythonPackages) buildPythonPackage python isPy27 pyqt5 sip pyqt-builder;
   inherit (darwin) autoSignDarwinBinariesHook;
 in buildPythonPackage rec {
   pname = "PyQtWebEngine";
diff --git a/pkgs/development/python-modules/pyquil/default.nix b/pkgs/development/python-modules/pyquil/default.nix
index 02a659e88c19..84a6d688ff57 100644
--- a/pkgs/development/python-modules/pyquil/default.nix
+++ b/pkgs/development/python-modules/pyquil/default.nix
@@ -12,7 +12,6 @@
 , pytest-httpx
 , pytest-mock
 , pytestCheckHook
-, pythonAtLeast
 , pythonOlder
 , pythonRelaxDepsHook
 , qcs-api-client
diff --git a/pkgs/development/python-modules/pyres/default.nix b/pkgs/development/python-modules/pyres/default.nix
index 4aeccc1d360a..c3e501cb92cb 100644
--- a/pkgs/development/python-modules/pyres/default.nix
+++ b/pkgs/development/python-modules/pyres/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchPypi, buildPythonPackage, fetchFromGitHub, simplejson, redis, setproctitle, nose, pkgs }:
+{ lib, stdenv, buildPythonPackage, fetchFromGitHub, simplejson, redis, setproctitle, nose, pkgs }:
 
 buildPythonPackage rec {
   pname = "pyres";
diff --git a/pkgs/development/python-modules/pyrr/default.nix b/pkgs/development/python-modules/pyrr/default.nix
index 4f7eb6623195..0cab5237dc68 100644
--- a/pkgs/development/python-modules/pyrr/default.nix
+++ b/pkgs/development/python-modules/pyrr/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, setuptools
 , multipledispatch
 , numpy
 }:
diff --git a/pkgs/development/python-modules/pysaml2/default.nix b/pkgs/development/python-modules/pysaml2/default.nix
index 3cd65c271e9a..03e947ea61b0 100644
--- a/pkgs/development/python-modules/pysaml2/default.nix
+++ b/pkgs/development/python-modules/pysaml2/default.nix
@@ -22,7 +22,7 @@
 }:
 
 let
-  pymongo3 = pymongo.overridePythonAttrs(old: rec {
+  pymongo3 = pymongo.overridePythonAttrs(_old: rec {
     version = "3.12.3";
     src = fetchPypi {
       pname = "pymongo";
diff --git a/pkgs/development/python-modules/pysigma/default.nix b/pkgs/development/python-modules/pysigma/default.nix
index 35f450460faf..5f38398ee914 100644
--- a/pkgs/development/python-modules/pysigma/default.nix
+++ b/pkgs/development/python-modules/pysigma/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, fetchpatch
 , packaging
 , poetry-core
 , pyparsing
diff --git a/pkgs/development/python-modules/pyspf/default.nix b/pkgs/development/python-modules/pyspf/default.nix
index 74e264b9da09..5bf8741dfdf3 100644
--- a/pkgs/development/python-modules/pyspf/default.nix
+++ b/pkgs/development/python-modules/pyspf/default.nix
@@ -1,4 +1,4 @@
-{ lib, python, buildPythonPackage, fetchFromGitHub, pydns }:
+{ lib, buildPythonPackage, fetchFromGitHub, pydns }:
 
 buildPythonPackage rec {
   pname = "pyspf";
diff --git a/pkgs/development/python-modules/pysptk/default.nix b/pkgs/development/python-modules/pysptk/default.nix
index 4051dc789d3c..b9bfdfd9c291 100644
--- a/pkgs/development/python-modules/pysptk/default.nix
+++ b/pkgs/development/python-modules/pysptk/default.nix
@@ -5,7 +5,6 @@
 , decorator
 , fetchPypi
 , numpy
-, pytestCheckHook
 , pythonOlder
 , scipy
 , six
diff --git a/pkgs/development/python-modules/pystemmer/default.nix b/pkgs/development/python-modules/pystemmer/default.nix
index 0df510e0b55d..158cf27213f9 100644
--- a/pkgs/development/python-modules/pystemmer/default.nix
+++ b/pkgs/development/python-modules/pystemmer/default.nix
@@ -1,6 +1,5 @@
 { lib
 , python
-, fetchPypi
 , fetchFromGitHub
 , fetchpatch
 , buildPythonPackage
diff --git a/pkgs/development/python-modules/pysvn/default.nix b/pkgs/development/python-modules/pysvn/default.nix
index 33daf6af75df..d7f2e2d8d81e 100644
--- a/pkgs/development/python-modules/pysvn/default.nix
+++ b/pkgs/development/python-modules/pysvn/default.nix
@@ -2,7 +2,6 @@
 , lib
 , buildPythonPackage
 , fetchurl
-, isPy3k
 , python
 , apr
 , aprutil
diff --git a/pkgs/development/python-modules/pytablewriter/default.nix b/pkgs/development/python-modules/pytablewriter/default.nix
index 07461e06a298..fc66666a441a 100644
--- a/pkgs/development/python-modules/pytablewriter/default.nix
+++ b/pkgs/development/python-modules/pytablewriter/default.nix
@@ -4,7 +4,6 @@
 , dataproperty
 , mbstrdecoder
 , pathvalidate
-, setuptools
 , tabledata
 , tcolorpy
 , typepy
diff --git a/pkgs/development/python-modules/pytest-astropy-header/default.nix b/pkgs/development/python-modules/pytest-astropy-header/default.nix
index aa88d42813ea..ef3cb399f378 100644
--- a/pkgs/development/python-modules/pytest-astropy-header/default.nix
+++ b/pkgs/development/python-modules/pytest-astropy-header/default.nix
@@ -1,9 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, fetchpatch
 , pytest
-, pytest-cov
 , pytestCheckHook
 , numpy
 , setuptools-scm
diff --git a/pkgs/development/python-modules/pytest-asyncio/default.nix b/pkgs/development/python-modules/pytest-asyncio/default.nix
index e13f67ec83b5..225ee7cdd18c 100644
--- a/pkgs/development/python-modules/pytest-asyncio/default.nix
+++ b/pkgs/development/python-modules/pytest-asyncio/default.nix
@@ -2,10 +2,7 @@
 , buildPythonPackage
 , callPackage
 , fetchFromGitHub
-, flaky
-, hypothesis
 , pytest
-, pytestCheckHook
 , pythonOlder
 , setuptools-scm
 }:
diff --git a/pkgs/development/python-modules/pytest-playwright/default.nix b/pkgs/development/python-modules/pytest-playwright/default.nix
index 9e620a6210a4..a2c5c9a40e38 100644
--- a/pkgs/development/python-modules/pytest-playwright/default.nix
+++ b/pkgs/development/python-modules/pytest-playwright/default.nix
@@ -4,7 +4,6 @@
 , playwright
 , pytest
 , pytest-base-url
-, pytestCheckHook
 , python-slugify
 , pythonOlder
 , setuptools-scm
diff --git a/pkgs/development/python-modules/pytest-services/default.nix b/pkgs/development/python-modules/pytest-services/default.nix
index 41890215025c..8d7eafa24ae2 100644
--- a/pkgs/development/python-modules/pytest-services/default.nix
+++ b/pkgs/development/python-modules/pytest-services/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, isPy3k
 , requests
 , psutil
 , pytest
diff --git a/pkgs/development/python-modules/pytest-testmon/default.nix b/pkgs/development/python-modules/pytest-testmon/default.nix
index dcdfba7285b5..c551a0d84ed8 100644
--- a/pkgs/development/python-modules/pytest-testmon/default.nix
+++ b/pkgs/development/python-modules/pytest-testmon/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , coverage
 , fetchFromGitHub
-, poetry-core
 , pytest
 , pythonOlder
 , setuptools
diff --git a/pkgs/development/python-modules/pytest/default.nix b/pkgs/development/python-modules/pytest/default.nix
index 80ea02356cdb..c4ad2a2e309b 100644
--- a/pkgs/development/python-modules/pytest/default.nix
+++ b/pkgs/development/python-modules/pytest/default.nix
@@ -3,7 +3,6 @@
 , callPackage
 , pythonOlder
 , fetchPypi
-, isPyPy
 , writeText
 
 # build
diff --git a/pkgs/development/python-modules/python-arango/default.nix b/pkgs/development/python-modules/python-arango/default.nix
index 0912daa20f46..7e0770214a74 100644
--- a/pkgs/development/python-modules/python-arango/default.nix
+++ b/pkgs/development/python-modules/python-arango/default.nix
@@ -5,7 +5,6 @@
 , pythonOlder
 , pytestCheckHook
 , pyjwt
-, pytest
 , mock
 , requests
 , requests-toolbelt
diff --git a/pkgs/development/python-modules/python-box/default.nix b/pkgs/development/python-modules/python-box/default.nix
index cc66888ad4e7..3b684621023a 100644
--- a/pkgs/development/python-modules/python-box/default.nix
+++ b/pkgs/development/python-modules/python-box/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchFromGitHub
 , msgpack
-, poetry-core
 , pytestCheckHook
 , pythonOlder
 , pyyaml
diff --git a/pkgs/development/python-modules/python-daemon/default.nix b/pkgs/development/python-modules/python-daemon/default.nix
index 6b49888143ec..040667a0f1cb 100644
--- a/pkgs/development/python-modules/python-daemon/default.nix
+++ b/pkgs/development/python-modules/python-daemon/default.nix
@@ -7,7 +7,6 @@
 , testscenarios
 , testtools
 , twine
-, python
 , pythonOlder
 , fetchpatch
 }:
diff --git a/pkgs/development/python-modules/python-family-hub-local/default.nix b/pkgs/development/python-modules/python-family-hub-local/default.nix
index 01d9da8423dd..fd520ed1f96e 100644
--- a/pkgs/development/python-modules/python-family-hub-local/default.nix
+++ b/pkgs/development/python-modules/python-family-hub-local/default.nix
@@ -4,7 +4,6 @@
 , async-timeout
 , pillow
 , fetchPypi
-, pytestCheckHook
 , pythonOlder
 }:
 
diff --git a/pkgs/development/python-modules/python-homewizard-energy/default.nix b/pkgs/development/python-modules/python-homewizard-energy/default.nix
index b7eaa9f3e6ce..3c82687718ba 100644
--- a/pkgs/development/python-modules/python-homewizard-energy/default.nix
+++ b/pkgs/development/python-modules/python-homewizard-energy/default.nix
@@ -5,7 +5,6 @@
 , buildPythonPackage
 , fetchFromGitHub
 , poetry-core
-, protobuf
 , pytest-asyncio
 , pytestCheckHook
 , pythonOlder
diff --git a/pkgs/development/python-modules/python-ldap/default.nix b/pkgs/development/python-modules/python-ldap/default.nix
index db9565607a66..d58b6efec97e 100644
--- a/pkgs/development/python-modules/python-ldap/default.nix
+++ b/pkgs/development/python-modules/python-ldap/default.nix
@@ -4,7 +4,6 @@
 , fetchFromGitHub
 , pyasn1
 , pyasn1-modules
-, pythonAtLeast
 , pythonOlder
 , pytestCheckHook
 , openldap
diff --git a/pkgs/development/python-modules/python-olm/default.nix b/pkgs/development/python-modules/python-olm/default.nix
index 39cd201c9655..b4eaaf77438b 100644
--- a/pkgs/development/python-modules/python-olm/default.nix
+++ b/pkgs/development/python-modules/python-olm/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, isPy3k, olm
+{ buildPythonPackage, isPy3k, olm
 , cffi
 , future
 , aspectlib
diff --git a/pkgs/development/python-modules/python-xmp-toolkit/default.nix b/pkgs/development/python-modules/python-xmp-toolkit/default.nix
index 428bf73beb15..82692a86fd3e 100644
--- a/pkgs/development/python-modules/python-xmp-toolkit/default.nix
+++ b/pkgs/development/python-modules/python-xmp-toolkit/default.nix
@@ -1,7 +1,6 @@
 { buildPythonPackage
 , exempi
 , fetchFromGitHub
-, mock
 , pytz
 , lib, stdenv
 }:
diff --git a/pkgs/development/python-modules/pythonfinder/default.nix b/pkgs/development/python-modules/pythonfinder/default.nix
index 79fb7ce78cbb..52b76b700c34 100644
--- a/pkgs/development/python-modules/pythonfinder/default.nix
+++ b/pkgs/development/python-modules/pythonfinder/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchFromGitHub
 , pytestCheckHook
 , attrs
diff --git a/pkgs/development/python-modules/pytorch-lightning/default.nix b/pkgs/development/python-modules/pytorch-lightning/default.nix
index 80c887e49771..fbe2cf2aa3f7 100644
--- a/pkgs/development/python-modules/pytorch-lightning/default.nix
+++ b/pkgs/development/python-modules/pytorch-lightning/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pythonOlder
 , fsspec
 , lightning-utilities
 , numpy
diff --git a/pkgs/development/python-modules/pyunifiprotect/default.nix b/pkgs/development/python-modules/pyunifiprotect/default.nix
index fac54d545a13..85b93e76c66a 100644
--- a/pkgs/development/python-modules/pyunifiprotect/default.nix
+++ b/pkgs/development/python-modules/pyunifiprotect/default.nix
@@ -9,7 +9,6 @@
 , orjson
 , packaging
 , pillow
-, poetry-core
 , py
 , pydantic
 , pyjwt
diff --git a/pkgs/development/python-modules/qiling/default.nix b/pkgs/development/python-modules/qiling/default.nix
index c9854e345276..1589e383e65c 100644
--- a/pkgs/development/python-modules/qiling/default.nix
+++ b/pkgs/development/python-modules/qiling/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , capstone
-, fetchFromGitHub
 , fetchPypi
 , gevent
 , keystone-engine
diff --git a/pkgs/development/python-modules/qiskit-aer/default.nix b/pkgs/development/python-modules/qiskit-aer/default.nix
index 60d5efc9e329..544655829c98 100644
--- a/pkgs/development/python-modules/qiskit-aer/default.nix
+++ b/pkgs/development/python-modules/qiskit-aer/default.nix
@@ -25,7 +25,6 @@
 , fixtures
 , pytest-timeout
 , qiskit-terra
-, setuptools
 , testtools
 }:
 
diff --git a/pkgs/development/python-modules/qiskit-machine-learning/default.nix b/pkgs/development/python-modules/qiskit-machine-learning/default.nix
index 28d572afc378..e9249ca29b32 100644
--- a/pkgs/development/python-modules/qiskit-machine-learning/default.nix
+++ b/pkgs/development/python-modules/qiskit-machine-learning/default.nix
@@ -1,6 +1,5 @@
 { lib
 , pythonOlder
-, pythonAtLeast
 , buildPythonPackage
 , fetchFromGitHub
 , fetchpatch
diff --git a/pkgs/development/python-modules/qiskit-terra/default.nix b/pkgs/development/python-modules/qiskit-terra/default.nix
index e46e706c8657..c4e71cfaffe4 100644
--- a/pkgs/development/python-modules/qiskit-terra/default.nix
+++ b/pkgs/development/python-modules/qiskit-terra/default.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, lib
+{ lib
 , pythonOlder
 , buildPythonPackage
 , fetchFromGitHub
diff --git a/pkgs/development/python-modules/qscintilla-qt4/default.nix b/pkgs/development/python-modules/qscintilla-qt4/default.nix
index a356bfddb934..0ddf031a39c5 100644
--- a/pkgs/development/python-modules/qscintilla-qt4/default.nix
+++ b/pkgs/development/python-modules/qscintilla-qt4/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, isPy3k
 , isPyPy
 , pkgs
 , python
diff --git a/pkgs/development/python-modules/qscintilla-qt5/default.nix b/pkgs/development/python-modules/qscintilla-qt5/default.nix
index 46622bc3e991..daf857a7320d 100644
--- a/pkgs/development/python-modules/qscintilla-qt5/default.nix
+++ b/pkgs/development/python-modules/qscintilla-qt5/default.nix
@@ -8,7 +8,7 @@
 }:
 
 let
-  inherit (pythonPackages) buildPythonPackage isPy3k python sip sipbuild pyqt5 pyqt-builder;
+  inherit (pythonPackages) buildPythonPackage isPy3k python sip pyqt5 pyqt-builder;
 in buildPythonPackage rec {
   pname = "qscintilla-qt5";
   version = qscintilla.version;
diff --git a/pkgs/development/python-modules/quantum-gateway/default.nix b/pkgs/development/python-modules/quantum-gateway/default.nix
index 43c9c8dcb2d3..2ef6a4aea818 100644
--- a/pkgs/development/python-modules/quantum-gateway/default.nix
+++ b/pkgs/development/python-modules/quantum-gateway/default.nix
@@ -6,7 +6,6 @@
 , pythonOlder
 , requests
 , requests-mock
-, setuptools-scm
 , urllib3
 }:
 
diff --git a/pkgs/development/python-modules/qutip/default.nix b/pkgs/development/python-modules/qutip/default.nix
index 4a49e3d70e7a..da23499f6ee2 100644
--- a/pkgs/development/python-modules/qutip/default.nix
+++ b/pkgs/development/python-modules/qutip/default.nix
@@ -4,7 +4,6 @@
 , cvxopt
 , cvxpy
 , cython
-, doCheck ? true
 , fetchFromGitHub
 , ipython
 , matplotlib
diff --git a/pkgs/development/python-modules/ray/default.nix b/pkgs/development/python-modules/ray/default.nix
index a8a8750ee3da..7f8b32ac37ed 100644
--- a/pkgs/development/python-modules/ray/default.nix
+++ b/pkgs/development/python-modules/ray/default.nix
@@ -4,7 +4,6 @@
 , aiosignal
 , attrs
 , autoPatchelfHook
-, buildBazelPackage
 , buildPythonPackage
 , fetchPypi
 , click
@@ -18,7 +17,6 @@
 , frozenlist
 , fsspec
 , gpustat
-, grpc
 , grpcio
 , gym
 , jsonschema
@@ -41,14 +39,12 @@
 , pythonOlder
 , pythonRelaxDepsHook
 , pyyaml
-, redis
 , requests
 , scikitimage
 , scipy
 , setproctitle
 , smart-open
 , starlette
-, stdenv
 , tabulate
 , tensorboardx
 , uvicorn
diff --git a/pkgs/development/python-modules/remi/default.nix b/pkgs/development/python-modules/remi/default.nix
index 1a6ac76db05c..a89fef18adfa 100644
--- a/pkgs/development/python-modules/remi/default.nix
+++ b/pkgs/development/python-modules/remi/default.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, lib
+{ lib
 , buildPythonPackage
 , fetchFromGitHub
 , pytestCheckHook
diff --git a/pkgs/development/python-modules/reportlab/default.nix b/pkgs/development/python-modules/reportlab/default.nix
index 460adce799ab..101cc5247de5 100644
--- a/pkgs/development/python-modules/reportlab/default.nix
+++ b/pkgs/development/python-modules/reportlab/default.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  ft = freetype.overrideAttrs (oldArgs: { dontDisableStatic = true; });
+  ft = freetype.overrideAttrs (_oldArgs: { dontDisableStatic = true; });
 in buildPythonPackage rec {
   pname = "reportlab";
   version = "3.6.12";
diff --git a/pkgs/development/python-modules/requests-aws4auth/default.nix b/pkgs/development/python-modules/requests-aws4auth/default.nix
index b240aa81509c..d1fcf1aafea9 100644
--- a/pkgs/development/python-modules/requests-aws4auth/default.nix
+++ b/pkgs/development/python-modules/requests-aws4auth/default.nix
@@ -3,7 +3,6 @@
 , fetchFromGitHub
 , httpx
 , pytestCheckHook
-, python
 , pythonOlder
 , requests
 , six
diff --git a/pkgs/development/python-modules/requests-hawk/default.nix b/pkgs/development/python-modules/requests-hawk/default.nix
index 52790b5f2cc9..a31e52961cd1 100644
--- a/pkgs/development/python-modules/requests-hawk/default.nix
+++ b/pkgs/development/python-modules/requests-hawk/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, python, mohawk, requests }:
+{ lib, buildPythonPackage, fetchPypi, mohawk, requests }:
 
 buildPythonPackage rec {
   pname = "requests-hawk";
diff --git a/pkgs/development/python-modules/requests-toolbelt/default.nix b/pkgs/development/python-modules/requests-toolbelt/default.nix
index cfb58b4faef4..5bafdde2911f 100644
--- a/pkgs/development/python-modules/requests-toolbelt/default.nix
+++ b/pkgs/development/python-modules/requests-toolbelt/default.nix
@@ -1,10 +1,8 @@
 { lib
 , betamax
 , buildPythonPackage
-, fetchpatch
 , fetchPypi
 , mock
-, pyopenssl
 , pytestCheckHook
 , requests
 }:
diff --git a/pkgs/development/python-modules/requests/default.nix b/pkgs/development/python-modules/requests/default.nix
index dfa4b16c8e98..227206409b8f 100644
--- a/pkgs/development/python-modules/requests/default.nix
+++ b/pkgs/development/python-modules/requests/default.nix
@@ -6,7 +6,6 @@
 , chardet
 , charset-normalizer
 , fetchPypi
-, fetchpatch
 , idna
 , pysocks
 , pytest-mock
diff --git a/pkgs/development/python-modules/riscof/default.nix b/pkgs/development/python-modules/riscof/default.nix
index d774e0ed3e8a..a9e9fdcf22b6 100644
--- a/pkgs/development/python-modules/riscof/default.nix
+++ b/pkgs/development/python-modules/riscof/default.nix
@@ -1,7 +1,6 @@
 { buildPythonPackage
 , fetchFromGitHub
 , lib
-, git
 , riscv-isac
 , riscv-config
 , jinja2
diff --git a/pkgs/development/python-modules/robomachine/default.nix b/pkgs/development/python-modules/robomachine/default.nix
index 768aaeb89cf6..3701c35291b3 100644
--- a/pkgs/development/python-modules/robomachine/default.nix
+++ b/pkgs/development/python-modules/robomachine/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchPypi, buildPythonPackage, pyparsing, robotframework, allpairspy }:
+{ lib, fetchPypi, buildPythonPackage, pyparsing, robotframework, allpairspy }:
 
 buildPythonPackage rec {
   pname = "RoboMachine";
diff --git a/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix b/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix
index f885d4df057f..a669d0756aa8 100644
--- a/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix
+++ b/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix
@@ -1,8 +1,6 @@
 { lib
-, stdenv
 , buildPythonPackage
 , fetchFromGitHub
-, python
 , robotframework
 , robotframework-pythonlibcore
 , selenium
diff --git a/pkgs/development/python-modules/rollbar/default.nix b/pkgs/development/python-modules/rollbar/default.nix
index 51b4af38b2e2..8160eeb48de1 100644
--- a/pkgs/development/python-modules/rollbar/default.nix
+++ b/pkgs/development/python-modules/rollbar/default.nix
@@ -3,7 +3,6 @@
 , blinker
 , buildPythonPackage
 , fetchPypi
-, fetchpatch
 , httpx
 , mock
 , pytestCheckHook
diff --git a/pkgs/development/python-modules/rova/default.nix b/pkgs/development/python-modules/rova/default.nix
index 5f419615dd53..033d70d9b3e6 100644
--- a/pkgs/development/python-modules/rova/default.nix
+++ b/pkgs/development/python-modules/rova/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pytestCheckHook
 , pythonOlder
 , requests
 }:
diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
index 52b04f4cccef..8921a78279d0 100644
--- a/pkgs/development/python-modules/sanic/default.nix
+++ b/pkgs/development/python-modules/sanic/default.nix
@@ -11,7 +11,6 @@
 , pytest-asyncio
 , pytestCheckHook
 , pythonOlder
-, pythonAtLeast
 , sanic-routing
 , sanic-testing
 , setuptools
diff --git a/pkgs/development/python-modules/scikit-build/default.nix b/pkgs/development/python-modules/scikit-build/default.nix
index f7a2c7e1b547..e8d308938166 100644
--- a/pkgs/development/python-modules/scikit-build/default.nix
+++ b/pkgs/development/python-modules/scikit-build/default.nix
@@ -3,14 +3,12 @@
 , fetchPypi
 , distro
 , packaging
-, python
 , setuptools
 , setuptools-scm
 , wheel
   # Test Inputs
 , cmake
 , cython
-, flake8
 , ninja
 , path
 , pytestCheckHook
diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
index bd2a9be69b67..8dd017d63381 100644
--- a/pkgs/development/python-modules/scikit-learn/default.nix
+++ b/pkgs/development/python-modules/scikit-learn/default.nix
@@ -2,7 +2,6 @@
 , lib
 , buildPythonPackage
 , fetchPypi
-, fetchpatch
 , gfortran
 , glibcLocales
 , numpy
diff --git a/pkgs/development/python-modules/scikit-misc/default.nix b/pkgs/development/python-modules/scikit-misc/default.nix
index ab37bdfd7e95..09213314dae2 100644
--- a/pkgs/development/python-modules/scikit-misc/default.nix
+++ b/pkgs/development/python-modules/scikit-misc/default.nix
@@ -3,7 +3,6 @@
 , buildPythonPackage
 , cython
 , gfortran
-, pytestCheckHook
 , numpy }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/scikit-rf/default.nix b/pkgs/development/python-modules/scikit-rf/default.nix
index c4a90132d9f9..1e59471e981e 100644
--- a/pkgs/development/python-modules/scikit-rf/default.nix
+++ b/pkgs/development/python-modules/scikit-rf/default.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, lib
+{ lib
 , pythonOlder
 , buildPythonPackage
 , fetchFromGitHub
diff --git a/pkgs/development/python-modules/scrapy/default.nix b/pkgs/development/python-modules/scrapy/default.nix
index 62756a4eab2c..39ed19d3419e 100644
--- a/pkgs/development/python-modules/scrapy/default.nix
+++ b/pkgs/development/python-modules/scrapy/default.nix
@@ -5,7 +5,6 @@
 , cryptography
 , cssselect
 , fetchPypi
-, fetchpatch
 , glibcLocales
 , installShellFiles
 , itemadapter
diff --git a/pkgs/development/python-modules/sensor-state-data/default.nix b/pkgs/development/python-modules/sensor-state-data/default.nix
index bf668cf4de9f..b7127053f070 100644
--- a/pkgs/development/python-modules/sensor-state-data/default.nix
+++ b/pkgs/development/python-modules/sensor-state-data/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, home-assistant-bluetooth
 , poetry-core
 , pytestCheckHook
 , pythonOlder
diff --git a/pkgs/development/python-modules/sentry-sdk/default.nix b/pkgs/development/python-modules/sentry-sdk/default.nix
index 34b0524a3a3f..a98a85f94906 100644
--- a/pkgs/development/python-modules/sentry-sdk/default.nix
+++ b/pkgs/development/python-modules/sentry-sdk/default.nix
@@ -4,7 +4,6 @@
 , apache-beam
 , asttokens
 , blinker
-, botocore
 , bottle
 , buildPythonPackage
 , celery
@@ -15,13 +14,11 @@
 , falcon
 , fetchFromGitHub
 , flask
-, flask-login
 , gevent
 , httpx
 , jsonschema
 , mock
 , pure-eval
-, pyramid
 , pyrsistent
 , pyspark
 , pytest-forked
@@ -33,7 +30,6 @@
 , sanic
 , sqlalchemy
 , tornado
-, trytond
 , urllib3
 , werkzeug
 }:
diff --git a/pkgs/development/python-modules/serialio/default.nix b/pkgs/development/python-modules/serialio/default.nix
index 2ee338c66631..a94c30b4be26 100644
--- a/pkgs/development/python-modules/serialio/default.nix
+++ b/pkgs/development/python-modules/serialio/default.nix
@@ -1,8 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pytest-asyncio
-, pytestCheckHook
 , pythonOlder
 , pyserial
 , sockio
diff --git a/pkgs/development/python-modules/servefile/default.nix b/pkgs/development/python-modules/servefile/default.nix
index 13d21b1be6c5..00296d1e0e1b 100644
--- a/pkgs/development/python-modules/servefile/default.nix
+++ b/pkgs/development/python-modules/servefile/default.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, buildPythonPackage
+{ buildPythonPackage
 , fetchFromGitHub
 , lib
 , pyopenssl
diff --git a/pkgs/development/python-modules/sfepy/default.nix b/pkgs/development/python-modules/sfepy/default.nix
index 6540ca851c98..988de7d19922 100644
--- a/pkgs/development/python-modules/sfepy/default.nix
+++ b/pkgs/development/python-modules/sfepy/default.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, lib
+{ lib
 , buildPythonPackage
 , fetchFromGitHub
 , numpy
diff --git a/pkgs/development/python-modules/sh/default.nix b/pkgs/development/python-modules/sh/default.nix
index 069afeca9b21..bc08dd622f7a 100644
--- a/pkgs/development/python-modules/sh/default.nix
+++ b/pkgs/development/python-modules/sh/default.nix
@@ -3,10 +3,6 @@
 , buildPythonPackage
 , fetchFromGitHub
 , poetry-core
-, python
-, lsof
-, glibcLocales
-, coreutils
 , pytestCheckHook
  }:
 
diff --git a/pkgs/development/python-modules/shiv/default.nix b/pkgs/development/python-modules/shiv/default.nix
index 0aa5931cbf2b..4f33566f8793 100644
--- a/pkgs/development/python-modules/shiv/default.nix
+++ b/pkgs/development/python-modules/shiv/default.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, lib
+{ lib
 , buildPythonPackage
 , fetchPypi
 , click
diff --git a/pkgs/development/python-modules/signalslot/default.nix b/pkgs/development/python-modules/signalslot/default.nix
index 4dd13c4c089f..2ae422d29129 100644
--- a/pkgs/development/python-modules/signalslot/default.nix
+++ b/pkgs/development/python-modules/signalslot/default.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, lib
+{ lib
 , buildPythonPackage
 , fetchPypi
 , pythonRelaxDepsHook
diff --git a/pkgs/development/python-modules/sip/default.nix b/pkgs/development/python-modules/sip/default.nix
index 5d6fde555d6f..d1b5e719b268 100644
--- a/pkgs/development/python-modules/sip/default.nix
+++ b/pkgs/development/python-modules/sip/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , buildPythonPackage
 , fetchPypi
 , setuptools
diff --git a/pkgs/development/python-modules/sjcl/default.nix b/pkgs/development/python-modules/sjcl/default.nix
index a44ceb91589f..c1134a84e868 100644
--- a/pkgs/development/python-modules/sjcl/default.nix
+++ b/pkgs/development/python-modules/sjcl/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pythonOlder
 , pycryptodome
 , unittestCheckHook
 }:
diff --git a/pkgs/development/python-modules/slack-sdk/default.nix b/pkgs/development/python-modules/slack-sdk/default.nix
index 6d805c35f021..7d4477fb6265 100644
--- a/pkgs/development/python-modules/slack-sdk/default.nix
+++ b/pkgs/development/python-modules/slack-sdk/default.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, lib
+{ lib
 , aiodns
 , aiohttp
 , boto3
diff --git a/pkgs/development/python-modules/slackclient/default.nix b/pkgs/development/python-modules/slackclient/default.nix
index 22d1ce93f731..a3b922b86dcc 100644
--- a/pkgs/development/python-modules/slackclient/default.nix
+++ b/pkgs/development/python-modules/slackclient/default.nix
@@ -10,10 +10,8 @@
 , mock
 , moto
 , psutil
-, pytest-cov
 , pytest-mock
 , pytestCheckHook
-, pytest-runner
 , requests
 , responses
 , sqlalchemy
diff --git a/pkgs/development/python-modules/slither-analyzer/default.nix b/pkgs/development/python-modules/slither-analyzer/default.nix
index ef2a897de21e..92a087fe66dc 100644
--- a/pkgs/development/python-modules/slither-analyzer/default.nix
+++ b/pkgs/development/python-modules/slither-analyzer/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , buildPythonPackage
 , crytic-compile
 , fetchFromGitHub
diff --git a/pkgs/development/python-modules/sniffio/default.nix b/pkgs/development/python-modules/sniffio/default.nix
index b16cebd557d8..f088d3659745 100644
--- a/pkgs/development/python-modules/sniffio/default.nix
+++ b/pkgs/development/python-modules/sniffio/default.nix
@@ -3,7 +3,6 @@
 , fetchPypi
 , glibcLocales
 , isPy3k
-, pythonOlder
 , pytestCheckHook
 , curio
 }:
diff --git a/pkgs/development/python-modules/socksio/default.nix b/pkgs/development/python-modules/socksio/default.nix
index ad0e8e2e6c07..ec925fc79306 100644
--- a/pkgs/development/python-modules/socksio/default.nix
+++ b/pkgs/development/python-modules/socksio/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, pythonAtLeast
 , flit-core
 , pytestCheckHook
 }:
diff --git a/pkgs/development/python-modules/softlayer/default.nix b/pkgs/development/python-modules/softlayer/default.nix
index 032b5827d258..c24b3a1570c5 100644
--- a/pkgs/development/python-modules/softlayer/default.nix
+++ b/pkgs/development/python-modules/softlayer/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , buildPythonPackage
 , click
 , fetchFromGitHub
diff --git a/pkgs/development/python-modules/soupsieve/default.nix b/pkgs/development/python-modules/soupsieve/default.nix
index cd5a0cd19404..cc7ab0fd48ae 100644
--- a/pkgs/development/python-modules/soupsieve/default.nix
+++ b/pkgs/development/python-modules/soupsieve/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , hatchling
-, isPy3k
 , backports_functools_lru_cache
 }:
 
diff --git a/pkgs/development/python-modules/spacy-alignments/default.nix b/pkgs/development/python-modules/spacy-alignments/default.nix
index d6081b486327..19b07a907393 100644
--- a/pkgs/development/python-modules/spacy-alignments/default.nix
+++ b/pkgs/development/python-modules/spacy-alignments/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchPypi
-, fetchpatch
 , buildPythonPackage
 , isPy3k
 , rustPlatform
diff --git a/pkgs/development/python-modules/spacy-loggers/default.nix b/pkgs/development/python-modules/spacy-loggers/default.nix
index ebc5df787bfb..a9d3f727bde2 100644
--- a/pkgs/development/python-modules/spacy-loggers/default.nix
+++ b/pkgs/development/python-modules/spacy-loggers/default.nix
@@ -1,5 +1,4 @@
 { lib
-, callPackage
 , fetchPypi
 , buildPythonPackage
 , wandb
diff --git a/pkgs/development/python-modules/spectral-cube/default.nix b/pkgs/development/python-modules/spectral-cube/default.nix
index 298ac0a27106..28af49402298 100644
--- a/pkgs/development/python-modules/spectral-cube/default.nix
+++ b/pkgs/development/python-modules/spectral-cube/default.nix
@@ -11,7 +11,6 @@
 , dask
 , pytestCheckHook
 , pytest-astropy
-, astropy-helpers
 , setuptools-scm
 }:
 
diff --git a/pkgs/development/python-modules/sphinx-autoapi/default.nix b/pkgs/development/python-modules/sphinx-autoapi/default.nix
index d8d98a803b8c..9d0ca4cb2dce 100644
--- a/pkgs/development/python-modules/sphinx-autoapi/default.nix
+++ b/pkgs/development/python-modules/sphinx-autoapi/default.nix
@@ -8,7 +8,6 @@
 , pythonOlder
 , pyyaml
 , sphinx
-, stdenv
 , typing-extensions
 , unidecode
 }:
diff --git a/pkgs/development/python-modules/sphinx-mdinclude/default.nix b/pkgs/development/python-modules/sphinx-mdinclude/default.nix
index ca7e574c82fb..a7dcc9d125d4 100644
--- a/pkgs/development/python-modules/sphinx-mdinclude/default.nix
+++ b/pkgs/development/python-modules/sphinx-mdinclude/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, fetchpatch
 , fetchPypi
 , flit-core
 , docutils
diff --git a/pkgs/development/python-modules/sphinx-prompt/default.nix b/pkgs/development/python-modules/sphinx-prompt/default.nix
index cc5d5f0b2eca..052c740995ed 100644
--- a/pkgs/development/python-modules/sphinx-prompt/default.nix
+++ b/pkgs/development/python-modules/sphinx-prompt/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, sphinxHook
 , sphinx
 }:
 
diff --git a/pkgs/development/python-modules/sphinxcontrib-bayesnet/default.nix b/pkgs/development/python-modules/sphinxcontrib-bayesnet/default.nix
index 06e00fbe1e93..e2930c2e92d0 100644
--- a/pkgs/development/python-modules/sphinxcontrib-bayesnet/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-bayesnet/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, buildPythonPackage, fetchPypi, sphinx, sphinxcontrib-tikz }:
+{ lib, buildPythonPackage, fetchPypi, sphinx, sphinxcontrib-tikz }:
 
 buildPythonPackage rec {
   pname = "sphinxcontrib-bayesnet";
diff --git a/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix b/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix
index 1486372b02ab..a4ad2ed41f23 100644
--- a/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , deepmerge
 , fetchPypi
-, fetchpatch
 , isPy27
 , setuptools-scm
 , jsonschema
diff --git a/pkgs/development/python-modules/spsdk/default.nix b/pkgs/development/python-modules/spsdk/default.nix
index 8ea41f00c123..6d486d6c7604 100644
--- a/pkgs/development/python-modules/spsdk/default.nix
+++ b/pkgs/development/python-modules/spsdk/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, dos2unix
 , pythonRelaxDepsHook
 , asn1crypto
 , astunparse
diff --git a/pkgs/development/python-modules/spyder/default.nix b/pkgs/development/python-modules/spyder/default.nix
index c1de80fc5161..4fa04ebfcf44 100644
--- a/pkgs/development/python-modules/spyder/default.nix
+++ b/pkgs/development/python-modules/spyder/default.nix
@@ -7,19 +7,16 @@
 , cloudpickle
 , cookiecutter
 , diff-match-patch
-, flake8
 , intervaltree
 , jedi
 , jellyfish
 , keyring
 , matplotlib
-, mccabe
 , nbconvert
 , numpy
 , numpydoc
 , psutil
 , pygments
-, pylint
 , pylint-venv
 , pyls-spyder
 , pyopengl
@@ -28,7 +25,6 @@
 , python-lsp-server
 , pyxdg
 , pyzmq
-, pycodestyle
 , qdarkstyle
 , qstylizer
 , qtawesome
diff --git a/pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix b/pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix
index b58fcffd94e5..530015cf17ec 100644
--- a/pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix
@@ -4,7 +4,6 @@
 , sqlalchemy
 , setuptools-scm
 , setuptools
-, sphinx
 , pytestCheckHook
 , pytest-sugar
 , pymysql
diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
index 85bfccf8e0eb..f4812c6920df 100644
--- a/pkgs/development/python-modules/sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy/default.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, lib
+{ lib
 , isPyPy
 , pythonOlder
 , fetchPypi
@@ -14,12 +13,9 @@
 , typing-extensions
 
 # optionals
-, aiosqlite
-, asyncmy
 , asyncpg
 , cx_oracle
 , mariadb
-, mypy
 , mysql-connector
 , mysqlclient
 , oracledb
@@ -28,7 +24,6 @@
 , psycopg2
 , psycopg2cffi
 # TODO: pymssql
-, pymysql
 , pyodbc
 # TODO: sqlcipher3
 
diff --git a/pkgs/development/python-modules/sqlite-utils/default.nix b/pkgs/development/python-modules/sqlite-utils/default.nix
index 24fdb5b2fa98..8a416f86ea6f 100644
--- a/pkgs/development/python-modules/sqlite-utils/default.nix
+++ b/pkgs/development/python-modules/sqlite-utils/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, fetchpatch
 , pythonOlder
 , click
 , click-default-group
diff --git a/pkgs/development/python-modules/sqltrie/default.nix b/pkgs/development/python-modules/sqltrie/default.nix
index 8a9c25c5353d..648927c59cb3 100644
--- a/pkgs/development/python-modules/sqltrie/default.nix
+++ b/pkgs/development/python-modules/sqltrie/default.nix
@@ -5,7 +5,6 @@
 , pythonOlder
 , pygtrie
 , orjson
-, python
 , setuptools-scm
 }:
 
diff --git a/pkgs/development/python-modules/stickytape/default.nix b/pkgs/development/python-modules/stickytape/default.nix
index c3c9d4423fd0..1f34596b85dd 100644
--- a/pkgs/development/python-modules/stickytape/default.nix
+++ b/pkgs/development/python-modules/stickytape/default.nix
@@ -1,8 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, nose
-, pytestCheckHook
 , pythonOlder
 , spur
 }:
diff --git a/pkgs/development/python-modules/streamz/default.nix b/pkgs/development/python-modules/streamz/default.nix
index b1c013790b65..96ca29a741c2 100644
--- a/pkgs/development/python-modules/streamz/default.nix
+++ b/pkgs/development/python-modules/streamz/default.nix
@@ -3,7 +3,6 @@
 , buildPythonPackage
 , confluent-kafka
 , distributed
-, fetchpatch
 , fetchPypi
 , flaky
 , graphviz
diff --git a/pkgs/development/python-modules/sunweg/default.nix b/pkgs/development/python-modules/sunweg/default.nix
index 0d2e00e59e54..5404fdd57372 100644
--- a/pkgs/development/python-modules/sunweg/default.nix
+++ b/pkgs/development/python-modules/sunweg/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pytestCheckHook
 , pythonOlder
 , requests
 }:
diff --git a/pkgs/development/python-modules/swspotify/default.nix b/pkgs/development/python-modules/swspotify/default.nix
index e2627660006b..0334605ae3f5 100644
--- a/pkgs/development/python-modules/swspotify/default.nix
+++ b/pkgs/development/python-modules/swspotify/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , buildPythonPackage
 , dbus-python
 , fetchFromGitHub
diff --git a/pkgs/development/python-modules/sybil/default.nix b/pkgs/development/python-modules/sybil/default.nix
index ab6d341b2647..30edd23f0fc0 100644
--- a/pkgs/development/python-modules/sybil/default.nix
+++ b/pkgs/development/python-modules/sybil/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pytestCheckHook
 , pythonOlder
 }:
 
diff --git a/pkgs/development/python-modules/tables/default.nix b/pkgs/development/python-modules/tables/default.nix
index cb6670c785db..1c7b7447be39 100644
--- a/pkgs/development/python-modules/tables/default.nix
+++ b/pkgs/development/python-modules/tables/default.nix
@@ -1,6 +1,5 @@
 { lib
 , fetchPypi
-, fetchpatch
 , buildPythonPackage
 , pythonOlder
 , blosc2
diff --git a/pkgs/development/python-modules/taskw/default.nix b/pkgs/development/python-modules/taskw/default.nix
index 32e40801c6ea..d845a5e3bc51 100644
--- a/pkgs/development/python-modules/taskw/default.nix
+++ b/pkgs/development/python-modules/taskw/default.nix
@@ -1,8 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, nose
-, tox
 , six
 , python-dateutil
 , kitchen
diff --git a/pkgs/development/python-modules/tesla-wall-connector/default.nix b/pkgs/development/python-modules/tesla-wall-connector/default.nix
index 9bce448f7d2a..b55bb8e4c75a 100644
--- a/pkgs/development/python-modules/tesla-wall-connector/default.nix
+++ b/pkgs/development/python-modules/tesla-wall-connector/default.nix
@@ -1,6 +1,5 @@
 { lib
 , aiohttp
-, aioresponses
 , aresponses
 , backoff
 , buildPythonPackage
diff --git a/pkgs/development/python-modules/testfixtures/default.nix b/pkgs/development/python-modules/testfixtures/default.nix
index af8153297531..eba08f3689f7 100644
--- a/pkgs/development/python-modules/testfixtures/default.nix
+++ b/pkgs/development/python-modules/testfixtures/default.nix
@@ -3,7 +3,6 @@
 , fetchPypi
 , mock
 , pytestCheckHook
-, pythonAtLeast
 , pythonOlder
 , sybil
 , twisted
diff --git a/pkgs/development/python-modules/textx/default.nix b/pkgs/development/python-modules/textx/default.nix
index f9541cf23ce2..f46fb35fe5d7 100644
--- a/pkgs/development/python-modules/textx/default.nix
+++ b/pkgs/development/python-modules/textx/default.nix
@@ -9,11 +9,6 @@
 , future
 , setuptools
 , callPackage
-, gprof2dot
-, html5lib
-, jinja2
-, memory_profiler
-, psutil
 , pytestCheckHook
 }:
 
diff --git a/pkgs/development/python-modules/theano-pymc/default.nix b/pkgs/development/python-modules/theano-pymc/default.nix
index ad0b93fe0940..f365a87bac9c 100644
--- a/pkgs/development/python-modules/theano-pymc/default.nix
+++ b/pkgs/development/python-modules/theano-pymc/default.nix
@@ -6,8 +6,6 @@
 , numpy
 , scipy
 , filelock
-, pytest
-, nose
 , parameterized
 }:
 
diff --git a/pkgs/development/python-modules/threadpoolctl/default.nix b/pkgs/development/python-modules/threadpoolctl/default.nix
index bfe40429127f..b981d711ec3e 100644
--- a/pkgs/development/python-modules/threadpoolctl/default.nix
+++ b/pkgs/development/python-modules/threadpoolctl/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , pythonOlder
 , fetchFromGitHub
-, flit
 , pytestCheckHook
 , numpy
 , scipy
diff --git a/pkgs/development/python-modules/tidalapi/default.nix b/pkgs/development/python-modules/tidalapi/default.nix
index 405b7cea1198..ed8d9d8dee8f 100644
--- a/pkgs/development/python-modules/tidalapi/default.nix
+++ b/pkgs/development/python-modules/tidalapi/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , buildPythonPackage
 , fetchPypi
 , python-dateutil
diff --git a/pkgs/development/python-modules/tololib/default.nix b/pkgs/development/python-modules/tololib/default.nix
index 6d2ad4815b5a..fa4c6e9df862 100644
--- a/pkgs/development/python-modules/tololib/default.nix
+++ b/pkgs/development/python-modules/tololib/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitLab
-, fetchpatch
 , pytestCheckHook
 , pythonOlder
 , setuptools-scm
diff --git a/pkgs/development/python-modules/tomli-w/default.nix b/pkgs/development/python-modules/tomli-w/default.nix
index 920063fd10eb..ea89145b5e3a 100644
--- a/pkgs/development/python-modules/tomli-w/default.nix
+++ b/pkgs/development/python-modules/tomli-w/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, callPackage
 , fetchFromGitHub
 , flit-core
 }:
diff --git a/pkgs/development/python-modules/tomli/default.nix b/pkgs/development/python-modules/tomli/default.nix
index 8f96a82ad6b8..269b640f04fc 100644
--- a/pkgs/development/python-modules/tomli/default.nix
+++ b/pkgs/development/python-modules/tomli/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, callPackage
 , fetchFromGitHub
 , flit-core
 , unittestCheckHook
diff --git a/pkgs/development/python-modules/torch/bin.nix b/pkgs/development/python-modules/torch/bin.nix
index 6847fd7d5889..dc7572ca871e 100644
--- a/pkgs/development/python-modules/torch/bin.nix
+++ b/pkgs/development/python-modules/torch/bin.nix
@@ -1,7 +1,6 @@
 { lib, stdenv
 , buildPythonPackage
 , fetchurl
-, isPy37
 , isPy38
 , isPy39
 , isPy310
diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
index 062fcea4334a..94d18f06400f 100644
--- a/pkgs/development/python-modules/torch/default.nix
+++ b/pkgs/development/python-modules/torch/default.nix
@@ -31,9 +31,7 @@
   linuxHeaders_5_19,
 
   # dependencies for torch.utils.tensorboard
-  pillow, six, future, tensorboard, protobuf,
-
-  isPy3k, pythonOlder,
+  pillow, six, future, tensorboard, protobuf, pythonOlder,
 
   # ROCm dependencies
   rocmSupport ? false,
diff --git a/pkgs/development/python-modules/torchaudio/bin.nix b/pkgs/development/python-modules/torchaudio/bin.nix
index f74ac8082388..2d6929b6ce2c 100644
--- a/pkgs/development/python-modules/torchaudio/bin.nix
+++ b/pkgs/development/python-modules/torchaudio/bin.nix
@@ -2,13 +2,11 @@
 , stdenv
 , buildPythonPackage
 , fetchurl
-, isPy37
 , isPy38
 , isPy39
 , isPy310
 , python
 , torch-bin
-, pythonOlder
 , pythonAtLeast
 }:
 
diff --git a/pkgs/development/python-modules/torchlibrosa/default.nix b/pkgs/development/python-modules/torchlibrosa/default.nix
index bab73b0dae93..01930e4d1095 100644
--- a/pkgs/development/python-modules/torchlibrosa/default.nix
+++ b/pkgs/development/python-modules/torchlibrosa/default.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, lib
+{ lib
 , buildPythonPackage
 , fetchPypi
 , fetchpatch
diff --git a/pkgs/development/python-modules/tornado/default.nix b/pkgs/development/python-modules/tornado/default.nix
index 478b0c936f99..3a3b31ef04f9 100644
--- a/pkgs/development/python-modules/tornado/default.nix
+++ b/pkgs/development/python-modules/tornado/default.nix
@@ -1,5 +1,4 @@
 { lib
-, python
 , buildPythonPackage
 , fetchFromGitHub
 , pytestCheckHook
diff --git a/pkgs/development/python-modules/tox/default.nix b/pkgs/development/python-modules/tox/default.nix
index de9707116600..1112fd7b456e 100644
--- a/pkgs/development/python-modules/tox/default.nix
+++ b/pkgs/development/python-modules/tox/default.nix
@@ -7,7 +7,6 @@
 , py
 , six
 , virtualenv
-, setuptools-scm
 , toml
 , tomli
 , filelock
diff --git a/pkgs/development/python-modules/tplink-omada-client/default.nix b/pkgs/development/python-modules/tplink-omada-client/default.nix
index a0188f907a60..6f4ea8872df1 100644
--- a/pkgs/development/python-modules/tplink-omada-client/default.nix
+++ b/pkgs/development/python-modules/tplink-omada-client/default.nix
@@ -3,7 +3,6 @@
 , buildPythonPackage
 , fetchPypi
 , hatchling
-, pytestCheckHook
 , pythonOlder
 }:
 
diff --git a/pkgs/development/python-modules/tpm2-pytss/default.nix b/pkgs/development/python-modules/tpm2-pytss/default.nix
index fe7df9d9efcf..d3d40e00ec5c 100644
--- a/pkgs/development/python-modules/tpm2-pytss/default.nix
+++ b/pkgs/development/python-modules/tpm2-pytss/default.nix
@@ -8,9 +8,7 @@
 , ibm-sw-tpm2
 , pkgconfig # see nativeBuildInputs
 , pkg-config # see nativeBuildInputs
-, pycparser
 , pytestCheckHook
-, python
 , pyyaml
 , setuptools-scm
 , tpm2-tss
diff --git a/pkgs/development/python-modules/trainer/default.nix b/pkgs/development/python-modules/trainer/default.nix
index cce979464a86..bf502e18ff60 100644
--- a/pkgs/development/python-modules/trainer/default.nix
+++ b/pkgs/development/python-modules/trainer/default.nix
@@ -1,9 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchpatch
 , fetchFromGitHub
-, pythonAtLeast
-
 , coqpit
 , fsspec
 , torch-bin
diff --git a/pkgs/development/python-modules/traits/default.nix b/pkgs/development/python-modules/traits/default.nix
index 36aa31086929..8185f491df21 100644
--- a/pkgs/development/python-modules/traits/default.nix
+++ b/pkgs/development/python-modules/traits/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , pythonOlder
-, numpy
 , pytestCheckHook
 }:
 
diff --git a/pkgs/development/python-modules/transitions/default.nix b/pkgs/development/python-modules/transitions/default.nix
index 9b054c823342..c752b9295134 100644
--- a/pkgs/development/python-modules/transitions/default.nix
+++ b/pkgs/development/python-modules/transitions/default.nix
@@ -2,7 +2,6 @@
 , stdenv
 , buildPythonPackage
 , fetchPypi
-, pythonAtLeast
 , six
 , pygraphviz
 , pytestCheckHook
diff --git a/pkgs/development/python-modules/transmission-rpc/default.nix b/pkgs/development/python-modules/transmission-rpc/default.nix
index a585ba5c4d35..e86714b6c0e4 100644
--- a/pkgs/development/python-modules/transmission-rpc/default.nix
+++ b/pkgs/development/python-modules/transmission-rpc/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, fetchPypi
 , poetry-core
 , pydantic
 , pytestCheckHook
diff --git a/pkgs/development/python-modules/tweedledum/default.nix b/pkgs/development/python-modules/tweedledum/default.nix
index af5a65a08037..a1d4802436c3 100644
--- a/pkgs/development/python-modules/tweedledum/default.nix
+++ b/pkgs/development/python-modules/tweedledum/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , buildPythonPackage
 , fetchFromGitHub
 , cmake
diff --git a/pkgs/development/python-modules/txtorcon/default.nix b/pkgs/development/python-modules/txtorcon/default.nix
index 6a4a098856b8..888dd6ac68cc 100644
--- a/pkgs/development/python-modules/txtorcon/default.nix
+++ b/pkgs/development/python-modules/txtorcon/default.nix
@@ -5,15 +5,11 @@
 , cryptography
 , fetchPypi
 , geoip
-, idna
 , incremental
 , lsof
 , mock
-, pyopenssl
 , pytestCheckHook
-, python
 , pythonOlder
-, service-identity
 , twisted
 , zope_interface
 }:
diff --git a/pkgs/development/python-modules/typer/default.nix b/pkgs/development/python-modules/typer/default.nix
index f02a0f0c5139..de383a64c971 100644
--- a/pkgs/development/python-modules/typer/default.nix
+++ b/pkgs/development/python-modules/typer/default.nix
@@ -2,7 +2,6 @@
 , stdenv
 , buildPythonPackage
 , colorama
-, fetchpatch
 , fetchPypi
 , flit-core
 , click
diff --git a/pkgs/development/python-modules/typing-extensions/default.nix b/pkgs/development/python-modules/typing-extensions/default.nix
index de6512b3e41b..3b3894bfad77 100644
--- a/pkgs/development/python-modules/typing-extensions/default.nix
+++ b/pkgs/development/python-modules/typing-extensions/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , flit-core
-, python
 , pythonOlder
 }:
 
diff --git a/pkgs/development/python-modules/uamqp/default.nix b/pkgs/development/python-modules/uamqp/default.nix
index e60d55094786..f1156c7ccdc0 100644
--- a/pkgs/development/python-modules/uamqp/default.nix
+++ b/pkgs/development/python-modules/uamqp/default.nix
@@ -6,7 +6,6 @@
 , cmake
 , CoreFoundation
 , enum34
-, fetchpatch
 , fetchPypi
 , isPy3k
 , libcxxabi
diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
index fc5023b5fcae..456276938851 100644
--- a/pkgs/development/python-modules/uvloop/default.nix
+++ b/pkgs/development/python-modules/uvloop/default.nix
@@ -11,7 +11,6 @@
 # Check Inputs
 , aiohttp
 , psutil
-, pyopenssl
 , pytest-forked
 , pytestCheckHook
 }:
diff --git a/pkgs/development/python-modules/variants/default.nix b/pkgs/development/python-modules/variants/default.nix
index e1483dbf96fd..40f0fb762abc 100644
--- a/pkgs/development/python-modules/variants/default.nix
+++ b/pkgs/development/python-modules/variants/default.nix
@@ -1,7 +1,5 @@
 { buildPythonPackage
-, isPy27
 , fetchPypi
-, pytest-runner
 , setuptools-scm
 , pytestCheckHook
 , six
diff --git a/pkgs/development/python-modules/vcrpy/default.nix b/pkgs/development/python-modules/vcrpy/default.nix
index 043d08a022bb..1cd3d0c502b9 100644
--- a/pkgs/development/python-modules/vcrpy/default.nix
+++ b/pkgs/development/python-modules/vcrpy/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, mock
 , pytest-httpbin
 , pytestCheckHook
 , pythonOlder
diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
index 034998fc904b..155546c1a3c7 100644
--- a/pkgs/development/python-modules/vdirsyncer/default.nix
+++ b/pkgs/development/python-modules/vdirsyncer/default.nix
@@ -11,7 +11,6 @@
 , hypothesis
 , pytestCheckHook
 , pytest-subtesthack
-, setuptools-scm
 , aiostream
 , aiohttp-oauthlib
 , aiohttp
diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
index 30e3fc43d63f..0febefd59509 100644
--- a/pkgs/development/python-modules/virtualenv/default.nix
+++ b/pkgs/development/python-modules/virtualenv/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , buildPythonPackage
 , pythonOlder
 , isPy27
@@ -12,7 +11,6 @@
 , hatchling
 , importlib-metadata
 , importlib-resources
-, pathlib2
 , platformdirs
 , pytest-freezegun
 , pytest-mock
diff --git a/pkgs/development/python-modules/volvooncall/default.nix b/pkgs/development/python-modules/volvooncall/default.nix
index 133c9401a293..2eb3229014ad 100644
--- a/pkgs/development/python-modules/volvooncall/default.nix
+++ b/pkgs/development/python-modules/volvooncall/default.nix
@@ -11,7 +11,6 @@
 , pytest-asyncio
 , pytestCheckHook
 , pythonOlder
-, setuptools
 , websockets
 }:
 
diff --git a/pkgs/development/python-modules/warlock/default.nix b/pkgs/development/python-modules/warlock/default.nix
index b0b16aed16a8..aaced1ec2398 100644
--- a/pkgs/development/python-modules/warlock/default.nix
+++ b/pkgs/development/python-modules/warlock/default.nix
@@ -5,7 +5,6 @@
 , poetry-core
 , jsonpatch
 , jsonschema
-, six
 , pytestCheckHook
 }:
 
diff --git a/pkgs/development/python-modules/watchdog/default.nix b/pkgs/development/python-modules/watchdog/default.nix
index 97dcc6c71776..a4f1136f33b8 100644
--- a/pkgs/development/python-modules/watchdog/default.nix
+++ b/pkgs/development/python-modules/watchdog/default.nix
@@ -3,7 +3,6 @@
 , buildPythonPackage
 , CoreServices
 , eventlet
-, fetchpatch
 , fetchPypi
 , flaky
 , pytest-timeout
diff --git a/pkgs/development/python-modules/watchfiles/default.nix b/pkgs/development/python-modules/watchfiles/default.nix
index 82060561a8d4..7d132f9179e3 100644
--- a/pkgs/development/python-modules/watchfiles/default.nix
+++ b/pkgs/development/python-modules/watchfiles/default.nix
@@ -4,13 +4,11 @@
 , buildPythonPackage
 , fetchFromGitHub
 , rustPlatform
-, setuptools-rust
 , pythonOlder
 , dirty-equals
 , pytest-mock
 , pytest-timeout
 , pytestCheckHook
-, python
 , CoreServices
 , libiconv
 }:
diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
index a6f3c6844546..230099b296c6 100644
--- a/pkgs/development/python-modules/weasyprint/default.nix
+++ b/pkgs/development/python-modules/weasyprint/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , buildPythonPackage
-, cairosvg
 , cffi
 , cssselect2
 , fetchPypi
diff --git a/pkgs/development/python-modules/web3/default.nix b/pkgs/development/python-modules/web3/default.nix
index c31fe93b0220..e7c45484516d 100644
--- a/pkgs/development/python-modules/web3/default.nix
+++ b/pkgs/development/python-modules/web3/default.nix
@@ -18,7 +18,6 @@
 , websockets
 # , eth-tester
 # , py-geth
-, pytestCheckHook
 , pythonOlder
 , pythonRelaxDepsHook
 }:
diff --git a/pkgs/development/python-modules/weboob/default.nix b/pkgs/development/python-modules/weboob/default.nix
index 79a88db2a576..5a26c67cdfed 100644
--- a/pkgs/development/python-modules/weboob/default.nix
+++ b/pkgs/development/python-modules/weboob/default.nix
@@ -16,7 +16,6 @@
 , pillow
 , prettytable
 , pyqt5
-, pytestCheckHook
 , python-dateutil
 , pythonOlder
 , pyyaml
diff --git a/pkgs/development/python-modules/webthing-ws/default.nix b/pkgs/development/python-modules/webthing-ws/default.nix
index 1e7b89e03b62..543df69d835b 100644
--- a/pkgs/development/python-modules/webthing-ws/default.nix
+++ b/pkgs/development/python-modules/webthing-ws/default.nix
@@ -3,7 +3,6 @@
 , async-timeout
 , buildPythonPackage
 , fetchFromGitHub
-, pytestCheckHook
 , pythonOlder
 }:
 
diff --git a/pkgs/development/python-modules/widgetsnbextension/default.nix b/pkgs/development/python-modules/widgetsnbextension/default.nix
index 65d5eebfeaa4..d6d1a513f0bb 100644
--- a/pkgs/development/python-modules/widgetsnbextension/default.nix
+++ b/pkgs/development/python-modules/widgetsnbextension/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , jupyter-packaging
-, notebook
 , ipywidgets
 }:
 
diff --git a/pkgs/development/python-modules/wifi/default.nix b/pkgs/development/python-modules/wifi/default.nix
index 45594c226ef0..1820a59c1ef6 100644
--- a/pkgs/development/python-modules/wifi/default.nix
+++ b/pkgs/development/python-modules/wifi/default.nix
@@ -4,7 +4,6 @@
 , pbkdf2
 , pytestCheckHook
 , pythonOlder
-, substituteAll
 , wirelesstools
 }:
 
diff --git a/pkgs/development/python-modules/wordcloud/default.nix b/pkgs/development/python-modules/wordcloud/default.nix
index 9886f2db1cb4..cb3695384de6 100644
--- a/pkgs/development/python-modules/wordcloud/default.nix
+++ b/pkgs/development/python-modules/wordcloud/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , cython
 , fetchFromGitHub
-, fetchpatch
 , matplotlib
 , mock
 , numpy
diff --git a/pkgs/development/python-modules/wxPython/4.1.nix b/pkgs/development/python-modules/wxPython/4.1.nix
index f3a5ca9061b8..9951b93557dd 100644
--- a/pkgs/development/python-modules/wxPython/4.1.nix
+++ b/pkgs/development/python-modules/wxPython/4.1.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchPypi
-, fetchpatch
 , buildPythonPackage
 , setuptools
 , which
@@ -12,7 +11,6 @@
 , cairo
 , ncurses
 , pango
-, wxGTK
 , gtk3
 , AGL
 , AudioToolbox
@@ -43,9 +41,6 @@
 , webkitgtk
 , autoPatchelfHook
 }:
-let
-  dynamic-linker = stdenv.cc.bintools.dynamicLinker;
-in
 buildPythonPackage rec {
   pname = "wxPython";
   version = "4.1.1";
diff --git a/pkgs/development/python-modules/xarray-einstats/default.nix b/pkgs/development/python-modules/xarray-einstats/default.nix
index c795568149ea..a1dec04ceb2c 100644
--- a/pkgs/development/python-modules/xarray-einstats/default.nix
+++ b/pkgs/development/python-modules/xarray-einstats/default.nix
@@ -5,7 +5,6 @@
 , flit-core
 , numba
 , numpy
-, pandas
 , pytestCheckHook
 , pythonOlder
 , scipy
diff --git a/pkgs/development/python-modules/xdis/default.nix b/pkgs/development/python-modules/xdis/default.nix
index 4528bad359d7..358ed5db8e6f 100644
--- a/pkgs/development/python-modules/xdis/default.nix
+++ b/pkgs/development/python-modules/xdis/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , click
 , fetchFromGitHub
-, fetchpatch
 , pytestCheckHook
 , pythonOlder
 , six
diff --git a/pkgs/development/python-modules/xgboost/default.nix b/pkgs/development/python-modules/xgboost/default.nix
index 5d0b3b561221..e02561e771d1 100644
--- a/pkgs/development/python-modules/xgboost/default.nix
+++ b/pkgs/development/python-modules/xgboost/default.nix
@@ -1,5 +1,4 @@
-{ lib
-, buildPythonPackage
+{ buildPythonPackage
 , pythonOlder
 , cmake
 , numpy
diff --git a/pkgs/development/python-modules/xknx/default.nix b/pkgs/development/python-modules/xknx/default.nix
index 33857bfbb76c..a894fbc969f9 100644
--- a/pkgs/development/python-modules/xknx/default.nix
+++ b/pkgs/development/python-modules/xknx/default.nix
@@ -3,8 +3,6 @@
 , fetchFromGitHub
 , cryptography
 , ifaddr
-, voluptuous
-, pyyaml
 , pytest-asyncio
 , pytestCheckHook
 , pythonOlder
diff --git a/pkgs/development/python-modules/xlib/default.nix b/pkgs/development/python-modules/xlib/default.nix
index c9fd70140301..a022c4b16d67 100644
--- a/pkgs/development/python-modules/xlib/default.nix
+++ b/pkgs/development/python-modules/xlib/default.nix
@@ -4,7 +4,6 @@
 , six
 , setuptools-scm
 , xorg
-, python
 , mock
 , nose
 , pytestCheckHook
diff --git a/pkgs/development/python-modules/xyzservices/default.nix b/pkgs/development/python-modules/xyzservices/default.nix
index aca00b20feba..2bd42da343c9 100644
--- a/pkgs/development/python-modules/xyzservices/default.nix
+++ b/pkgs/development/python-modules/xyzservices/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, fetchFromGitHub
 , fetchPypi
 , mercantile
 , pytestCheckHook
diff --git a/pkgs/development/python-modules/z3c-checkversions/default.nix b/pkgs/development/python-modules/z3c-checkversions/default.nix
index 7678b223297c..d78f5a449f65 100644
--- a/pkgs/development/python-modules/z3c-checkversions/default.nix
+++ b/pkgs/development/python-modules/z3c-checkversions/default.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, lib
+{ lib
 , buildPythonPackage
 , fetchPypi
 , python
diff --git a/pkgs/development/python-modules/zamg/default.nix b/pkgs/development/python-modules/zamg/default.nix
index 9f363bd150c5..c85b2fc4bda1 100644
--- a/pkgs/development/python-modules/zamg/default.nix
+++ b/pkgs/development/python-modules/zamg/default.nix
@@ -1,6 +1,5 @@
 { lib
 , aiohttp
-, aresponses
 , buildPythonPackage
 , fetchFromGitHub
 , poetry-core
diff --git a/pkgs/development/python-modules/zeep/default.nix b/pkgs/development/python-modules/zeep/default.nix
index dc37c5315ac4..3fddc3616814 100644
--- a/pkgs/development/python-modules/zeep/default.nix
+++ b/pkgs/development/python-modules/zeep/default.nix
@@ -6,7 +6,6 @@
 , cached-property
 , defusedxml
 , fetchFromGitHub
-, fetchpatch
 , freezegun
 , httpx
 , isodate
diff --git a/pkgs/development/python-modules/zigpy-cc/default.nix b/pkgs/development/python-modules/zigpy-cc/default.nix
index 54c750d94bbf..6809dd8691b8 100644
--- a/pkgs/development/python-modules/zigpy-cc/default.nix
+++ b/pkgs/development/python-modules/zigpy-cc/default.nix
@@ -2,7 +2,6 @@
 , asynctest
 , buildPythonPackage
 , fetchFromGitHub
-, pyserial
 , pyserial-asyncio
 , pytest-asyncio
 , pytestCheckHook
diff --git a/pkgs/development/python-modules/zigpy-xbee/default.nix b/pkgs/development/python-modules/zigpy-xbee/default.nix
index 86fa26af68e9..c3f8486c9425 100644
--- a/pkgs/development/python-modules/zigpy-xbee/default.nix
+++ b/pkgs/development/python-modules/zigpy-xbee/default.nix
@@ -2,7 +2,6 @@
 , asynctest
 , buildPythonPackage
 , fetchFromGitHub
-, fetchpatch
 , pyserial
 , pyserial-asyncio
 , pytest-asyncio
diff --git a/pkgs/development/python-modules/zimports/default.nix b/pkgs/development/python-modules/zimports/default.nix
index 53c4bd8ed208..b5093f1b760f 100644
--- a/pkgs/development/python-modules/zimports/default.nix
+++ b/pkgs/development/python-modules/zimports/default.nix
@@ -1,5 +1,4 @@
 { lib
-, isPy3k
 , fetchFromGitHub
 , buildPythonPackage
 , flake8-import-order
